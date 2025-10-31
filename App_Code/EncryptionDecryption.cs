using System;
using System.IO;
using System.Security.Cryptography;
using System.Text;

public static class EncryptionDecryption
{
    // AES Encryption Key (you can store this securely in Web.config)
    private static readonly string key = "ITCTRLS@2025_Key123";

    public static string Encrypt(string plainText)
    {
        if (string.IsNullOrEmpty(plainText))
            return string.Empty;

        byte[] iv = new byte[16];
        byte[] array;

        using (Aes aes = Aes.Create())
        {
            aes.Key = Encoding.UTF8.GetBytes(key.PadRight(32).Substring(0, 32));
            aes.IV = iv;

            ICryptoTransform encryptor = aes.CreateEncryptor(aes.Key, aes.IV);

            using (MemoryStream memoryStream = new MemoryStream())
            {
                using (CryptoStream cryptoStream = new CryptoStream(memoryStream, encryptor, CryptoStreamMode.Write))
                using (StreamWriter streamWriter = new StreamWriter(cryptoStream))
                {
                    streamWriter.Write(plainText);
                }

                array = memoryStream.ToArray();
            }
        }

        // Convert to Base64, then to ASCII-safe Hex
        string base64 = Convert.ToBase64String(array);
        StringBuilder hex = new StringBuilder();
        foreach (char c in base64)
        {
            hex.Append(((int)c).ToString("X2")); // ASCII to Hex
        }

        return hex.ToString();
    }

    public static string Decrypt(string hexCipher)
    {
        if (string.IsNullOrEmpty(hexCipher))
            return string.Empty;

        // Convert back from ASCII hex to Base64
        StringBuilder base64 = new StringBuilder();
        for (int i = 0; i < hexCipher.Length; i += 2)
        {
            string hexPair = hexCipher.Substring(i, 2);
            base64.Append((char)Convert.ToInt32(hexPair, 16));
        }

        byte[] buffer = Convert.FromBase64String(base64.ToString());

        byte[] iv = new byte[16];
        string result;

        using (Aes aes = Aes.Create())
        {
            aes.Key = Encoding.UTF8.GetBytes(key.PadRight(32).Substring(0, 32));
            aes.IV = iv;

            ICryptoTransform decryptor = aes.CreateDecryptor(aes.Key, aes.IV);

            using (MemoryStream memoryStream = new MemoryStream(buffer))
            using (CryptoStream cryptoStream = new CryptoStream(memoryStream, decryptor, CryptoStreamMode.Read))
            using (StreamReader streamReader = new StreamReader(cryptoStream))
            {
                result = streamReader.ReadToEnd();
            }
        }

        return result;
    }
}

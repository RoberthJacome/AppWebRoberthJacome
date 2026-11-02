using System;
using System.Collections.Generic;
using System.Text;

namespace WebAppPoliMusicV2.Helpers
{
    public class JsonHelper
    {
        /// <summary>
        /// Convierte un DataTable a JSON string
        /// </summary>
        public static string DataTableToJson(System.Data.DataTable dt)
        {
            StringBuilder json = new StringBuilder();
            json.Append("[");

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    json.Append("{");
                    for (int j = 0; j < dt.Columns.Count; j++)
                    {
                        json.Append("\"" + dt.Columns[j].ColumnName + "\":\"" + EscapeJsonString(dt.Rows[i][j].ToString()) + "\"");
                        if (j < dt.Columns.Count - 1)
                            json.Append(",");
                    }
                    json.Append("}");
                    if (i < dt.Rows.Count - 1)
                        json.Append(",");
                }
            }

            json.Append("]");
            return json.ToString();
        }

        /// <summary>
        /// Convierte un diccionario a JSON string
        /// </summary>
        public static string DictionaryToJson(Dictionary<string, object> dict)
        {
            StringBuilder json = new StringBuilder();
            json.Append("{");

            int count = 0;
            foreach (var kvp in dict)
            {
                json.Append("\"" + kvp.Key + "\":");

                if (kvp.Value is string)
                    json.Append("\"" + EscapeJsonString(kvp.Value.ToString()) + "\"");
                else if (kvp.Value is bool)
                    json.Append(kvp.Value.ToString().ToLower());
                else if (kvp.Value is int || kvp.Value is long || kvp.Value is double)
                    json.Append(kvp.Value);
                else
                    json.Append("\"" + EscapeJsonString(kvp.Value.ToString()) + "\"");

                count++;
                if (count < dict.Count)
                    json.Append(",");
            }

            json.Append("}");
            return json.ToString();
        }

        /// <summary>
        /// Convierte una lista de diccionarios a JSON array string
        /// </summary>
        public static string DictionaryListToJson(List<Dictionary<string, object>> list)
        {
            StringBuilder json = new StringBuilder();
            json.Append("[");

            for (int i = 0; i < list.Count; i++)
            {
                json.Append(DictionaryToJson(list[i]));
                if (i < list.Count - 1)
                    json.Append(",");
            }

            json.Append("]");
            return json.ToString();
        }

        /// <summary>
        /// Escapa caracteres especiales en strings JSON
        /// </summary>
        private static string EscapeJsonString(string str)
        {
            if (str == null || str == "")
                return "";

            StringBuilder sb = new StringBuilder();
            foreach (char c in str)
            {
                switch (c)
                {
                    case '"':
                        sb.Append("\\\"");
                        break;
                    case '\\':
                        sb.Append("\\\\");
                        break;
                    case '\b':
                        sb.Append("\\b");
                        break;
                    case '\f':
                        sb.Append("\\f");
                        break;
                    case '\n':
                        sb.Append("\\n");
                        break;
                    case '\r':
                        sb.Append("\\r");
                        break;
                    case '\t':
                        sb.Append("\\t");
                        break;
                    default:
                        sb.Append(c);
                        break;
                }
            }
            return sb.ToString();
        }
    }
}

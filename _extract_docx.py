import docx

doc = docx.Document(r'E:\cursor_file\template\合肥工业大学毕业设计（论文）写作规范.docx')
with open(r'E:\cursor_file\template\docx_utf8.txt', 'w', encoding='utf-8') as f:
    for i, para in enumerate(doc.paragraphs):
        text = para.text.strip()
        if text:
            f.write(f'[{i}] [{para.style.name}] {text}\n')
print('done')

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() => runApp(const BooksApp());
const green = Color(0xFF244D3A), paper = Color(0xFFF5F0E5);
class BooksApp extends StatelessWidget {
 const BooksApp({super.key});
 @override Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner:false,title:'BOOKS',theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:green),scaffoldBackgroundColor:paper),home:const LibraryScreen());
}
class Lesson {
 final String title,group,rule,example,task;
 const Lesson(this.title,this.group,this.rule,this.example,this.task);
}
const pythonLessons=<Lesson>[
 Lesson('Python чист?','Асосҳо','Python забони барномасозии сатҳи баланд аст. Код аз боло ба поён иҷро мешавад.','print("Салом, ҷаҳон!")','Барнома навис, ки номи худро чоп кунад.'),
 Lesson('Тағйирёбандаҳо','Асосҳо','Тағйирёбанда маълумотро нигоҳ медорад.','name = "Ali"\nage = 18\nprint(name, age)','Тағйирёбандаи city соз.'),
 Lesson('Навъҳои маълумот','Асосҳо','int — бутун; float — касрӣ; str — матн; bool — True ё False.','age = 20\nprice = 12.5\nname = "Python"\nactive = True','Барои ҳар чор навъ тағйирёбанда соз.'),
 Lesson('Амалиётҳои математикӣ','Асосҳо','+ ҷамъ, - тарҳ, * зарб, / тақсим, // тақсими бутун, % бақия, ** дараҷа.','a, b = 17, 5\nprint(a // b)\nprint(a % b)','Бақияи тақсими 29 ба 4-ро ҳисоб кун.'),
 Lesson('Шартҳои if / else','Идоракунӣ','Шарт иҷрои кодро вобаста ба True ё False интихоб мекунад.','score = 75\nif score >= 50:\n    print("Гузашт")\nelse:\n    print("Нагузашт")','Мусбат ё манфӣ будани ададро муайян кун.'),
 Lesson('Даври for','Даврҳо','for барои гузаштан аз рӯйи пайдарпайӣ истифода мешавад. range(5) 0 то 4 медиҳад.','for i in range(1, 6):\n    print(i)','Ададҳои аз 1 то 10-ро чоп кун.'),
 Lesson('Даври while','Даврҳо','while то вақте ки шарт True аст такрор мешавад.','n = 3\nwhile n > 0:\n    print(n)\n    n -= 1','Бо while ададҳои 1 то 5-ро чоп кун.'),
 Lesson('Функсияҳо','Функсияҳо','def функсия месозад, return натиҷаро бармегардонад.','def add(a, b):\n    return a + b\n\nprint(add(4, 6))','Функсияи square соз, ки квадрати ададро баргардонад.'),
 Lesson('Рӯйхатҳо (list)','Маҷмӯаҳо','Рӯйхат якчанд қиматро нигоҳ медорад. Индекс аз 0 сар мешавад. append() илова мекунад.','numbers = [2, 4, 6]\nnumbers.append(8)\nprint(numbers[0])','Рӯйхати 5 ном соз.'),
 Lesson('Tuple ва Set','Маҷмӯаҳо','tuple тағйирнопазир аст. set қиматҳои такрорнашавандаро нигоҳ медорад.','point = (3, 4)\nunique = {1, 2, 2, 3}','Аз [1,1,2,3,3] маҷмӯи бе такрор соз.'),
 Lesson('Луғатҳо (dict)','Маҷмӯаҳо','dict маълумотро бо ҷуфти калид ва қимат нигоҳ медорад.','student = {"name": "Ali", "age": 19}\nprint(student["name"])','Луғати мошин бо brand ва year соз.'),
 Lesson('Сатрҳо (str)','Маълумот','len() дарозӣ, lower() ҳарфҳои хурд ва upper() ҳарфҳои калон медиҳад.','word = "Python"\nprint(len(word))\nprint(word.upper())','Калимаи худро ба ҳарфҳои калон табдил деҳ.'),
 Lesson('Файлҳо','Амалӣ','open() файлро мекушояд. with онро баъди истифода мебандад.','with open("note.txt", "w", encoding="utf-8") as f:\n    f.write("Салом")','Матнро ба файли note.txt навис.'),
 Lesson('Хатогиҳо','Амалӣ','try/except хатогиҳои вақти иҷроишро коркард мекунад.','try:\n    n = int(input("Адад: "))\n    print(10 / n)\nexcept (ValueError, ZeroDivisionError):\n    print("Вуруди нодуруст")','Вуруди ададро бехатар санҷ.'),
 Lesson('Синфҳо ва объектҳо','ООП','class қолаби объект аст. __init__ ҳангоми сохтани объект иҷро мешавад.','class Car:\n    def __init__(self, brand):\n        self.brand = brand\n\ncar = Car("Toyota")','Синфи Book бо title соз.'),
 Lesson('Атрибут ва методҳо','ООП','Атрибут хусусияти объект аст; метод функсияест, ки дар дохили синф муайян мешавад. self ба объекти ҷорӣ ишора мекунад.','class Student:\n    def __init__(self, name):\n        self.name = name\n    def introduce(self):\n        return f"Ман {self.name} ҳастам"\n\ns = Student("Фозил")\nprint(s.introduce())','Ба синфи Student методи age илова кун.'),
 Lesson('Созанда ва __str__','ООП','__init__ маълумоти ибтидоиро месозад. __str__ намуди матнии объектро муайян мекунад.','class Book:\n    def __init__(self, title):\n        self.title = title\n    def __str__(self):\n        return self.title\n\nprint(Book("Python"))','Барои Car созандаи brand ва __str__ навис.'),
 Lesson('Меросбарӣ (Inheritance)','ООП','Синфи фарзанд хусусият ва методҳои синфи падарро мерос мегирад.','class Animal:\n    def speak(self):\n        return "Овоз"\nclass Dog(Animal):\n    pass\n\nprint(Dog().speak())','Синфи Cat аз Animal мерос гирад.'),
 Lesson('super()','ООП','super() методи синфи падарро даъват мекунад, масалан созандаи онро.','class Person:\n    def __init__(self, name):\n        self.name = name\nclass Student(Person):\n    def __init__(self, name, grade):\n        super().__init__(name)\n        self.grade = grade','Синфи Teacher аз Person мерос гирад ва subject дошта бошад.'),
 Lesson('Инкапсулятсия','ООП','Инкапсулятсия идора кардани дастрасӣ ба маълумоти объект аст. Номи _field ишораи шартии дохилӣ мебошад.','class Account:\n    def __init__(self, balance):\n        self._balance = balance\n    def get_balance(self):\n        return self._balance','Синфи Account бо методи deposit соз.'),
 Lesson('Полиморфизм','ООП','Полиморфизм имкон медиҳад, ки объектҳои гуногун методи якном дошта бошанд, аммо рафторашон фарқ кунад.','class Dog:\n    def sound(self): return "Гав-гав"\nclass Cat:\n    def sound(self): return "Мяу"\nfor animal in [Dog(), Cat()]:\n    print(animal.sound())','Синфҳои Bird ва Cow бо методи sound соз.'),
 Lesson('Методҳои class ва static','ООП','@classmethod ба синф тавассути cls дастрасӣ дорад; @staticmethod ба self ё cls ниёз надорад.','class MathTool:\n    @staticmethod\n    def double(n): return n * 2\nprint(MathTool.double(5))','Ба синф методи static барои квадрат илова кун.'),
 Lesson('Композиция','ООП','Композиция сохтани объекти мураккаб аз объектҳои дигар аст: як синф объекти синфи дигарро истифода мебарад.','class Engine:\n    def start(self): return "Engine on"\nclass Car:\n    def __init__(self): self.engine = Engine()\ncar = Car()\nprint(car.engine.start())','Синфи Computer соз, ки объекти Processor дошта бошад.'),
 Lesson('Машқи ҷамъбастии ООП','ООП','Лоиҳаи хурд ҳамаи мафҳумҳои асосии ООП-ро якҷо мекунад: синф, объект, атрибут, метод ва меросбарӣ.','class Book:\n    def __init__(self, title, author):\n        self.title = title\n        self.author = author\n    def info(self):\n        return f"{self.title} — {self.author}"\n\nclass Ebook(Book):\n    def __init__(self, title, author, size):\n        super().__init__(title, author)\n        self.size = size','Синфи Library соз, ки чанд объект Book-ро нигоҳ дорад.')
];
const cultureLessons=<Lesson>[
 Lesson('Мафҳуми фарҳанг','Асосҳо','Фарҳанг маҷмӯи арзишҳои моддӣ ва маънавӣ, дониш ва меъёрҳои ҷомеа мебошад.','Моддӣ: бино, асбоб. Маънавӣ: илм, санъат, забон.','Ду намунаи фарҳанги моддӣ ва маънавиро навис.'),
 Lesson('Фарҳанги моддӣ ва маънавӣ','Навъҳо','Фарҳанги моддӣ бо ашё; фарҳанги маънавӣ бо ғоя, дониш ва арзишҳо алоқаманд аст.','Осорхона — моддӣ. Забон ва адабиёт — маънавӣ.','Меъморӣ ба кадом навъ дохил мешавад?'),
 Lesson('Функсияҳои фарҳанг','Нақш','Фарҳанг вазифаҳои маърифатӣ, тарбиявӣ, коммуникативӣ, танзимӣ ва ҳифзи меросро иҷро мекунад.','Забон муоширатро таъмин мекунад; анъана таҷрибаро мегузаронад.','Се вазифаи фарҳангро шарҳ деҳ.'),
 Lesson('Мероси фарҳангӣ','Мерос','Мероси фарҳангӣ ёдгориҳо, анъанаҳо, дониш ва осори таърихии меросмонда мебошад.','Ёдгориҳои таърихӣ ва ҳунарҳои мардумӣ.','Як намунаи мероси фарҳангии Тоҷикистонро шарҳ деҳ.'),
 Lesson('Фарҳанг ва ҷомеа','Ҷомеа','Арзишҳо рафторро шакл медиҳанд ва ҷомеа фарҳангро тағйир медиҳад.','Меъёрҳои эҳтиром муносибатҳои иҷтимоиро танзим мекунанд.','Мисоли таъсири ҷомеа ба фарҳанг биёр.')
];
class LibraryScreen extends StatefulWidget {
 const LibraryScreen({super.key});
 @override State<LibraryScreen> createState()=>_LibraryScreenState();
}
class BookEntry {
 final String title,author,description,kind;
 final String? filePath;
 const BookEntry({required this.title,required this.author,required this.description,required this.kind,this.filePath});
 Map<String,dynamic> toJson()=>{'title':title,'author':author,'description':description,'kind':kind,'filePath':filePath};
 factory BookEntry.fromJson(Map<String,dynamic> json)=>BookEntry(title:json['title'] as String,author:(json['author']??'') as String,description:(json['description']??'') as String,kind:(json['kind']??'Китоби матнӣ') as String,filePath:json['filePath'] as String?);
}
class _LibraryScreenState extends State<LibraryScreen> {
 final List<BookEntry> customBooks=[];
 String search='';
 @override void initState(){super.initState();_loadBooks();}
 Future<File> _libraryFile() async {final dir=await getApplicationDocumentsDirectory();return File('${dir.path}/books_library.json');}
 Future<void> _loadBooks() async {try{final file=await _libraryFile();if(await file.exists()){final decoded=jsonDecode(await file.readAsString()) as List;final loaded=decoded.map((e)=>BookEntry.fromJson(Map<String,dynamic>.from(e as Map))).toList();if(mounted)setState(()=>customBooks.addAll(loaded));}}catch(_){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Рӯйхати китобҳо хонда нашуд.')));}}
 Future<void> _saveBooks() async {final file=await _libraryFile();await file.writeAsString(jsonEncode(customBooks.map((b)=>b.toJson()).toList()));}
 Future<void> addBook() async {
  String title='',author='',description='',kind='Китоби матнӣ';
  final result=await showDialog<BookEntry>(context:context,builder:(dialogContext)=>StatefulBuilder(builder:(dialogContext,setDialogState)=>AlertDialog(
   title:const Text('Илова кардани китоб'),
   content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
    TextField(decoration:const InputDecoration(labelText:'Номи китоб *'),onChanged:(v)=>title=v),
    TextField(decoration:const InputDecoration(labelText:'Муаллиф'),onChanged:(v)=>author=v),
    TextField(maxLines:3,decoration:const InputDecoration(labelText:'Тавсиф'),onChanged:(v)=>description=v),
    const SizedBox(height:12),
    DropdownButtonFormField<String>(initialValue:kind,decoration:const InputDecoration(labelText:'Навъи китоб'),items:const [DropdownMenuItem(value:'Китоби матнӣ',child:Text('Китоби матнӣ')),DropdownMenuItem(value:'PDF',child:Text('PDF — интихоб аз телефон')),DropdownMenuItem(value:'Китоби тасвирӣ',child:Text('Китоби тасвирӣ'))],onChanged:(v){if(v!=null)setDialogState(()=>kind=v);})
   ])),
   actions:[TextButton(onPressed:()=>Navigator.pop(dialogContext),child:const Text('Бекор')),FilledButton(onPressed:(){final t=title.trim();if(t.isNotEmpty){Navigator.pop(dialogContext,BookEntry(title:t,author:author.trim(),description:description.trim(),kind:kind));}},child:const Text('Илова'))]
  )));
  if(result==null||!mounted)return;
  BookEntry saved=result;
  if(result.kind=='PDF'){
   try{
    final picked=await FilePicker.pickFile(type:FileType.custom,allowedExtensions:['pdf']);
    if(picked==null)return;
    final bytes=await picked.readAsBytes();
    final dir=await getApplicationDocumentsDirectory();
    final safeName='book_${DateTime.now().microsecondsSinceEpoch}.pdf';
    final file=File('${dir.path}/$safeName');
    await file.writeAsBytes(bytes,flush:true);
    saved=BookEntry(title:result.title,author:result.author,description:result.description,kind:'PDF',filePath:file.path);
   }catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('PDF илова нашуд: $e')));return;}
  }
  setState(()=>customBooks.add(saved));
  try{await _saveBooks();}catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Китоб илова шуд, аммо сабт нашуд: $e')));}
 }
 @override
 Widget build(BuildContext context) {
  final query = search.trim().toLowerCase();
  final filtered = customBooks.where((item) =>
   ('${item.title} ${item.author} ${item.description}').toLowerCase().contains(query)).toList();
  final pythonMatches = pythonLessons.where((lesson) =>
   ('${lesson.title} ${lesson.group} ${lesson.rule} ${lesson.task}').toLowerCase().contains(query)).toList();
  final cultureMatches = cultureLessons.where((lesson) =>
   ('${lesson.title} ${lesson.group} ${lesson.rule} ${lesson.task}').toLowerCase().contains(query)).toList();
  final isSearching = query.isNotEmpty;

  return Scaffold(
   backgroundColor: const Color(0xFFF3F1E9),
   appBar: AppBar(
    backgroundColor: const Color(0xFFF3F1E9),
    surfaceTintColor: Colors.transparent,
    leadingWidth: 62,
    leading: Padding(
     padding: const EdgeInsets.all(9),
     child: SvgPicture.asset('assets/books_logo.svg', fit: BoxFit.contain),
    ),
    title: const Text('BOOKS', style: TextStyle(
     fontWeight: FontWeight.w900, letterSpacing: 2, color: green,
    )),
    actions: [
     IconButton(
      tooltip: 'Илова кардани китоб',
      onPressed: addBook,
      icon: const Icon(Icons.add_circle_outline, color: green, size: 28),
     ),
    ],
   ),
   body: CustomScrollView(
    slivers: [
     SliverPadding(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
      sliver: SliverList(
       delegate: SliverChildListDelegate([
        Container(
         padding: const EdgeInsets.all(22),
         decoration: BoxDecoration(
          gradient: const LinearGradient(
           begin: Alignment.topLeft,
           end: Alignment.bottomRight,
           colors: [Color(0xFF10251D), Color(0xFF315D45)],
          ),
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
           BoxShadow(color: green.withOpacity(.18), blurRadius: 18, offset: const Offset(0, 8)),
          ],
         ),
         child: Row(
          children: [
           Expanded(
            child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
              const Text('КИТОБХОНАИ ДОНИШ', style: TextStyle(
               color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900,
              )),
              const SizedBox(height: 8),
              const Text('Ҷаҳони дониш — дар як ҷо', style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 16),
              Container(
               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
               decoration: BoxDecoration(color: Colors.white.withOpacity(.13), borderRadius: BorderRadius.circular(30)),
               child: const Text('КИТОБ • ОМӮЗИШ • САНҶИШ', style: TextStyle(
                color: Color(0xFFF0DCA8), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1,
               )),
              ),
             ],
            ),
           ),
           const SizedBox(width: 14),
           Container(
            width: 82, height: 94, padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(color: Colors.white.withOpacity(.10), borderRadius: BorderRadius.circular(18)),
            child: SvgPicture.asset('assets/books_logo.svg', fit: BoxFit.contain),
           ),
          ],
         ),
        ),
        const SizedBox(height: 22),
        const Text('Ҷустуҷӯ', style: TextStyle(
         fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF1D3027),
        )),
        const SizedBox(height: 9),
        TextField(
         key: const ValueKey('book-search'),
         onChanged: (value) => setState(() => search = value),
         decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, color: green),
          suffixIcon: isSearching
           ? IconButton(onPressed: () => setState(() => search = ''), icon: const Icon(Icons.close))
           : const Icon(Icons.tune, color: green),
          hintText: 'Номи китоб ё мавзӯъро навис...',
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 17, horizontal: 16),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(17),
           borderSide: BorderSide(color: Colors.black.withOpacity(.05)),
          ),
          focusedBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(17),
           borderSide: const BorderSide(color: green, width: 1.5),
          ),
         ),
        ),
        if (isSearching) ...[
         const SizedBox(height: 20),
         _sectionHeading('НАТИҶАИ ҶУСТУҶӮ', Icons.manage_search),
         if (pythonMatches.isEmpty && cultureMatches.isEmpty && filtered.isEmpty)
          const Padding(
           padding: EdgeInsets.all(18),
           child: Text('Ҳеҷ натиҷа ёфт нашуд. Калимаи дигарро санҷ.', textAlign: TextAlign.center),
          ),
         ...pythonMatches.map((lesson) => _SearchResult(
          title: lesson.title,
          subtitle: 'Python • ${lesson.group}',
          icon: Icons.code,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LessonDetail(lesson: lesson))),
         )),
         ...cultureMatches.map((lesson) => _SearchResult(
          title: lesson.title,
          subtitle: 'Фарҳангшиносӣ • ${lesson.group}',
          icon: Icons.menu_book,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LessonDetail(lesson: lesson))),
         )),
         ...filtered.map((item) => _SearchResult(
          title: item.title,
          subtitle: item.kind,
          icon: Icons.library_books,
          onTap: item.filePath == null
           ? null
           : () => Navigator.push(context, MaterialPageRoute(builder: (_) => PdfReader(path: item.filePath!, title: item.title))),
         )),
        ] else ...[
         const SizedBox(height: 23),
         _sectionHeading('КИТОБҲОИ АСОСӢ', Icons.auto_stories),
         const SizedBox(height: 10),
         _BookFeatureCard(
          title: 'Фарҳангшиносӣ',
          subtitle: 'Китоби асосӣ',
          detail: '251 саҳифа • хондани саҳифа ба саҳифа',
          icon: Icons.account_balance,
          tag: '251 САҲИФА',
          tone: const Color(0xFF8D633B),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CultureReader())),
         ),
         const SizedBox(height: 12),
         _BookFeatureCard(
          title: 'Python — аз асос то ООП',
          subtitle: 'Курси омӯзишӣ',
          detail: 'Дарс • мисол • машқ • ООП',
          icon: Icons.code,
          tag: 'PYTHON',
          tone: green,
          onTap: () => Navigator.push(context, MaterialPageRoute(
           builder: (_) => const LessonList(title: 'Python — аз асос то ООП', lessons: pythonLessons),
          )),
         ),
         const SizedBox(height: 23),
         _sectionHeading('ОМӮЗИШ ВА САНҶИШ', Icons.school),
         const SizedBox(height: 10),
         _ActionCard(
          icon: Icons.quiz,
          title: 'Тестҳо ва имтиҳонҳо',
          subtitle: 'Фанро интихоб кун ва дониши худро бисанҷ',
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizCatalogScreen())),
         ),
         const SizedBox(height: 9),
         _ActionCard(
          icon: Icons.add_box_outlined,
          title: 'Илова кардани китоби нав',
          subtitle: 'PDF ё китоби шахсиро аз телефон ворид кун',
          onTap: addBook,
         ),
         if (customBooks.isNotEmpty) ...[
          const SizedBox(height: 23),
          _sectionHeading('КИТОБҲОИ МАН (${customBooks.length})', Icons.bookmarks_outlined),
          const SizedBox(height: 10),
          ...customBooks.map((item) => Card(
           elevation: 0,
           color: Colors.white,
           margin: const EdgeInsets.only(bottom: 9),
           shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
            side: BorderSide(color: Colors.black.withOpacity(.045)),
           ),
           child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            leading: Container(
             width: 52, height: 64,
             decoration: BoxDecoration(color: const Color(0xFFE9E4D7), borderRadius: BorderRadius.circular(10)),
             child: Icon(item.kind == 'PDF' ? Icons.picture_as_pdf : Icons.menu_book, color: green, size: 29),
            ),
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w800)),
            subtitle: Text([if (item.author.isNotEmpty) item.author, item.kind].join(' • ')),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: green),
            onTap: item.filePath == null
             ? null
             : () => Navigator.push(context, MaterialPageRoute(builder: (_) => PdfReader(path: item.filePath!, title: item.title))),
           ),
          )),
         ],
        ],
        const SizedBox(height: 8),
        Center(
         child: Text('BOOKS • Китобхона ва омӯзиш', style: TextStyle(
          color: Colors.black.withOpacity(.42), fontSize: 11, letterSpacing: .5,
         )),
        ),
       ]),
      ),
     ),
    ],
   ),
  );
 }

 Widget _sectionHeading(String title, IconData icon) => Row(
  children: [
   Icon(icon, color: green, size: 20),
   const SizedBox(width: 8),
   Text(title, style: const TextStyle(color: green, fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: .7)),
  ],
 );

}
class _SearchResult extends StatelessWidget {
 final String title,subtitle;final IconData icon;final VoidCallback? onTap;
 const _SearchResult({required this.title,required this.subtitle,required this.icon,required this.onTap});
 @override Widget build(BuildContext context)=>Card(elevation:0,color:Colors.white,margin:const EdgeInsets.only(bottom:8),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(14)),child:ListTile(leading:CircleAvatar(backgroundColor:const Color(0xFFE6EDE5),child:Icon(icon,color:green)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.w700)),subtitle:Text(subtitle),trailing:const Icon(Icons.chevron_right),onTap:onTap));
}
class _BookFeatureCard extends StatelessWidget {
 final String title,subtitle,detail,tag;final IconData icon;final Color tone;final VoidCallback onTap;
 const _BookFeatureCard({required this.title,required this.subtitle,required this.detail,required this.icon,required this.tag,required this.tone,required this.onTap});
 @override Widget build(BuildContext context)=>Material(color:Colors.white,borderRadius:BorderRadius.circular(20),child:InkWell(borderRadius:BorderRadius.circular(20),onTap:onTap,child:Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(borderRadius:BorderRadius.circular(20),border:Border.all(color:Colors.black.withOpacity(.05)),boxShadow:[BoxShadow(color:Colors.black.withOpacity(.025),blurRadius:10,offset:const Offset(0,4))]),child:Row(children:[Container(width:65,height:82,decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:[tone,tone.withOpacity(.72)]),borderRadius:const BorderRadius.horizontal(left:Radius.circular(7),right:Radius.circular(12)),boxShadow:[BoxShadow(color:tone.withOpacity(.2),blurRadius:8,offset:const Offset(3,4))]),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:const Color(0xFFF5E8C8),size:29),const SizedBox(height:8),Container(height:2,width:30,color:const Color(0xFFE7D19B))])),const SizedBox(width:14),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(subtitle.toUpperCase(),style:TextStyle(color:tone,fontWeight:FontWeight.w900,fontSize:10,letterSpacing:1)),const SizedBox(height:5),Text(title,style:const TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:Color(0xFF1D3027))),const SizedBox(height:4),Text(detail,style:const TextStyle(color:Colors.black54,fontSize:12)),const SizedBox(height:9),Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:5),decoration:BoxDecoration(color:tone.withOpacity(.09),borderRadius:BorderRadius.circular(20)),child:Text(tag,style:TextStyle(color:tone,fontSize:9,fontWeight:FontWeight.w900,letterSpacing:.7)))])),const Icon(Icons.chevron_right,color:green,size:25)]))));
}
class _ActionCard extends StatelessWidget {
 final IconData icon;final String title,subtitle;final VoidCallback onTap;
 const _ActionCard({required this.icon,required this.title,required this.subtitle,required this.onTap});
 @override Widget build(BuildContext context)=>Card(elevation:0,color:Colors.white,margin:EdgeInsets.zero,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16)),child:ListTile(contentPadding:const EdgeInsets.symmetric(horizontal:15,vertical:7),leading:Container(width:44,height:44,decoration:BoxDecoration(color:const Color(0xFFE6EDE5),borderRadius:BorderRadius.circular(13)),child:Icon(icon,color:green)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.w800)),subtitle:Text(subtitle,style:const TextStyle(fontSize:12)),trailing:const Icon(Icons.chevron_right,color:green),onTap:onTap));
}
class LessonList extends StatelessWidget {
 final String title;final List<Lesson> lessons;
 const LessonList({super.key,required this.title,required this.lessons});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(title)),body:ListView.builder(itemCount:lessons.length,itemBuilder:(context,i){final l=lessons[i];return Card(color:Colors.white,child:ListTile(leading:CircleAvatar(child:Text((i+1).toString())),title:Text(l.title),subtitle:Text(l.group),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>LessonDetail(lesson:l)))));}));
}
class LessonDetail extends StatefulWidget {
 final Lesson lesson;const LessonDetail({super.key,required this.lesson});
 @override State<LessonDetail> createState()=>_LessonDetailState();
}
class _LessonDetailState extends State<LessonDetail>{
 final answer=TextEditingController();
 String feedback='';
 @override void dispose(){answer.dispose();super.dispose();}
 String normalize(String value)=>value.toLowerCase().replaceAll(RegExp(r'[^a-zа-яё0-9]+'), '');
 bool checkAnswer(Lesson lesson,String value){
  final v=normalize(value); if(v.isEmpty)return false;
  switch(lesson.title){
   case 'Python чист?': return v.contains('print') && v.contains('салом');
   case 'Тағйирёбандаҳо': return v.contains('city') && v.contains('=');
   case 'Навъҳои маълумот': return ['int','float','str','bool'].every(v.contains);
   case 'Амалиётҳои математикӣ': return v.contains('1');
   case 'Шартҳои if / else': return v.contains('if') && (v.contains('>') || v.contains('<'));
   case 'Даври for': return v.contains('for') && v.contains('range');
   case 'Даври while': return v.contains('while');
   case 'Функсияҳо': return v.contains('def') && v.contains('square') && v.contains('return');
   case 'Рӯйхатҳо (list)': return v.contains('[') && v.contains(']');
   case 'Tuple ва Set': return v.contains('set');
   case 'Луғатҳо (dict)': return v.contains('{') && v.contains(':');
   case 'Сатрҳо (str)': return v.contains('upper');
   case 'Файлҳо': return v.contains('open') && v.contains('write');
   case 'Хатогиҳо': return v.contains('try') && v.contains('except');
   case 'Синфҳо ва объектҳо': return v.contains('class') && v.contains('book');
   default: return v.length >= 12;
  }
 }
 @override Widget build(BuildContext context){final l=widget.lesson;return Scaffold(appBar:AppBar(title:Text(l.title)),body:ListView(padding:const EdgeInsets.all(18),children:[
 Text(l.group.toUpperCase(),style:const TextStyle(color:green,fontWeight:FontWeight.bold)),const SizedBox(height:10),Text(l.title,style:const TextStyle(fontSize:25,fontWeight:FontWeight.w900)),
 const SizedBox(height:18),const Text('ҚОИДА / ШАРҲ',style:TextStyle(fontWeight:FontWeight.w900,color:green)),Text(l.rule,style:const TextStyle(fontSize:16,height:1.5)),
 const SizedBox(height:18),const Text('МИСОЛ',style:TextStyle(fontWeight:FontWeight.w900,color:green)),Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:const Color(0xFF14251F),borderRadius:BorderRadius.circular(12)),child:SelectableText(l.example,style:const TextStyle(color:Color(0xFFE9D5A7),fontFamily:'monospace'))),
 const SizedBox(height:18),const Text('МАШҚ',style:TextStyle(fontWeight:FontWeight.w900,color:green)),Text(l.task),TextField(controller:answer,maxLines:4,decoration:const InputDecoration(hintText:'Ҷавоб ё кодро навис...',border:OutlineInputBorder())),
 if(feedback.isNotEmpty) Padding(padding:const EdgeInsets.symmetric(vertical:10),child:Text(feedback,style:TextStyle(fontWeight:FontWeight.bold,color:feedback.startsWith('Дуруст')?green:Colors.deepOrange))),
 FilledButton(onPressed:(){setState(()=>feedback=checkAnswer(l,answer.text)?'Дуруст! Ҷавоб талаботи асосии машқро дорад.':'Ҷавоб нопурра аст. Қоида ва мисолро муқоиса кун.');},child:const Text('Санҷидани машқ'))
 ]));}
}
class CultureReader extends StatefulWidget {const CultureReader({super.key});@override State<CultureReader> createState()=>_CultureReaderState();}
class _CultureReaderState extends State<CultureReader>{
 late final PageController page;int current=0;static const total=251;
 @override void initState(){super.initState();page=PageController();}
 @override void dispose(){page.dispose();super.dispose();}
 void jump(){final c=TextEditingController(text:(current+1).toString());showDialog(context:context,builder:(_)=>AlertDialog(title:const Text('Рақами саҳифа'),content:TextField(controller:c,keyboardType:TextInputType.number),actions:[TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Бекор')),FilledButton(onPressed:(){final n=int.tryParse(c.text);if(n!=null&&n>=1&&n<=total){page.jumpToPage(n-1);Navigator.pop(context);}},child:const Text('Гузар'))]));}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Фарҳангшиносӣ'),actions:[IconButton(onPressed:jump,icon:const Icon(Icons.find_in_page)),Padding(padding:const EdgeInsets.only(right:14),child:Center(child:Text((current+1).toString()+'/$total')))]),
 body:LayoutBuilder(builder:(context,constraints)=>PageView.builder(controller:page,itemCount:total,onPageChanged:(i)=>setState(()=>current=i),itemBuilder:(context,index)=>AnimatedBuilder(animation:page,child:InteractiveViewer(minScale:1,maxScale:4,child:Image.asset('assets/pages/'+(index+1).toString().padLeft(3,'0')+'.jpg',fit:BoxFit.contain,width:constraints.maxWidth,height:constraints.maxHeight,errorBuilder:(_,__,___)=>const Center(child:Text('Саҳифа ёфт нашуд')))),builder:(context,child){final p=page.hasClients?(page.page??page.initialPage.toDouble()):0.0;final d=(p-index).clamp(-1.0,1.0);return Transform(alignment:d>0?Alignment.centerLeft:Alignment.centerRight,transform:Matrix4.identity()..setEntry(3,2,0.0012)..rotateY(d*0.42),child:Opacity(opacity:(1-d.abs()*0.18).clamp(0.0,1.0),child:child));}))),
 bottomNavigationBar:SafeArea(child:Padding(padding:const EdgeInsets.all(12),child:Row(children:[Expanded(child:OutlinedButton(onPressed:current>0?()=>page.previousPage(duration:const Duration(milliseconds:380),curve:Curves.easeInOutCubic):null,child:const Text('Пешина'))),const SizedBox(width:10),Expanded(child:FilledButton(onPressed:current<total-1?()=>page.nextPage(duration:const Duration(milliseconds:380),curve:Curves.easeInOutCubic):null,child:const Text('Баъдӣ')))]))));
}
class Question {final String subject,question,explanation;final List<String> answers;final int correct;const Question(this.subject,this.question,this.answers,this.correct,this.explanation);}
const questions=<Question>[
 Question('Python','Кадом калима функсия месозад?',['func','def','function','make'],1,'def калимаи калидӣ барои функсия аст.'),
 Question('Python','Натиҷаи 17 % 5 чанд аст?',['2','3','3.4','5'],0,'% бақияи тақсимро медиҳад.'),
 Question('Python','Индекси аввалини list чанд аст?',['1','-1','0','2'],2,'Индекси рӯйхат аз 0 оғоз мешавад.'),
 Question('Python','Кадом навъ True ё False нигоҳ медорад?',['str','bool','float','list'],1,'bool навъи мантиқӣ аст.'),
 Question('Python','Барои илова ба охири list кадом метод аст?',['push','add','append','insertEnd'],2,'append() элементро ба охир илова мекунад.'),
 Question('Python','range(3) кадом қиматҳоро медиҳад?',['1,2,3','0,1,2','0,1,2,3','3'],1,'range(3) аз 0 то 2 аст.'),
 Question('Python','Кадом оператор баробариро месанҷад?',['=','==','!=','=>'],1,'== муқоиса мекунад, = қимат таъин мекунад.'),
 Question('Python','Барои коркарди хатогӣ кадом сохтор аст?',['if/else','for/in','try/except','def/return'],2,'try/except хатогиҳоро коркард мекунад.'),
 Question('Python','Кадом маҷмӯа такрориро нест мекунад?',['list','tuple','set','str'],2,'set танҳо элементҳои нодирро нигоҳ медорад.'),
 Question('Python','Кадом функсия дарозии сатрро медиҳад?',['size()','len()','countAll()','long()'],1,'len() шумораи элементҳоро медиҳад.'),
 Question('Фарҳангшиносӣ','Фарҳанг чиро дар бар мегирад?',['Танҳо биноҳо','Арзишҳои моддӣ ва маънавӣ','Танҳо пул','Танҳо қонун'],1,'Фарҳанг ҳам моддӣ ва ҳам маънавӣ мебошад.'),
 Question('Фарҳангшиносӣ','Кадомаш фарҳанги маънавист?',['Асбоб','Бино','Забон','Либос'],2,'Забон унсури фарҳанги маънавӣ аст.'),
 Question('Фарҳангшиносӣ','Кадом вазифа таҷрибаро ба наслҳо мегузаронад?',['Ҳифзи мерос','Тиҷорат','Нақлиёт','Истеҳсол'],0,'Фарҳанг мерос ва таҷрибаро нигоҳ медорад.'),
 Question('Фарҳангшиносӣ','Мероси фарҳангӣ чист?',['Танҳо ашёи нав','Осор, анъана ва донишҳои меросӣ','Танҳо варзиш','Танҳо технология'],1,'Мероси фарҳангӣ аз наслҳо ба наслҳо мегузарад.'),
 Question('Фарҳангшиносӣ','Фарҳанг ба ҷомеа чӣ таъсир дорад?',['Меъёр ва рафторро шакл медиҳад','Ҳеҷ таъсир надорад','Танҳо ҳаворо тағйир медиҳад','Танҳо иқтисодро ҳисоб мекунад'],0,'Арзишҳо ва меъёрҳои фарҳангӣ рафторро роҳнамоӣ мекунанд.')
];
class QuizCatalogScreen extends StatelessWidget {
 const QuizCatalogScreen({super.key});
 @override Widget build(BuildContext context) {
  final groups=<String,List<Question>>{};
  for(final q in questions){groups.putIfAbsent(q.subject,()=>[]).add(q);}
  return Scaffold(appBar:AppBar(title:const Text('Интихоби тест')),
   body:ListView(padding:const EdgeInsets.all(16),children:[
    const Text('Аввал китоб ё фанро интихоб кун. Тест худкор оғоз намешавад.',style:TextStyle(fontSize:16)),
    const SizedBox(height:12),
    ...groups.entries.map((entry)=>Card(color:Colors.white,child:ListTile(
     leading:const CircleAvatar(child:Icon(Icons.quiz)),
     title:Text(entry.key,style:const TextStyle(fontWeight:FontWeight.bold)),
     subtitle:Text('${entry.value.length} савол • интихоб бо хоҳиши худ'),
     trailing:const Icon(Icons.chevron_right),
     onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>QuizSetupScreen(subject:entry.key,questionPool:entry.value))),
    ))),
    const SizedBox(height:12),
    Card(color:Colors.white,child:ListTile(leading:const Icon(Icons.shuffle),title:const Text('Тести омехта'),subtitle:const Text('Аз ҳамаи фанҳо — танҳо бо интихоби ту'),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>QuizSetupScreen(subject:'Тести омехта',questionPool:questions))))),
   ]));
 }
}
class QuizSetupScreen extends StatefulWidget {
 final String subject; final List<Question> questionPool;
 const QuizSetupScreen({super.key,required this.subject,required this.questionPool});
 @override State<QuizSetupScreen> createState()=>_QuizSetupScreenState();
}
class _QuizSetupScreenState extends State<QuizSetupScreen>{
 int count=10,seconds=15;
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text('Танзими тест: ${widget.subject}')),
  body:ListView(padding:const EdgeInsets.all(18),children:[
   Text('Саволҳо: ${widget.questionPool.length}',style:const TextStyle(fontWeight:FontWeight.bold)),
   const SizedBox(height:12),const Text('Шумораи саволҳоро интихоб кун'),
   Wrap(spacing:8,children:[5,10,15,20].where((v)=>v<=widget.questionPool.length).map((v)=>ChoiceChip(label:Text('$v савол'),selected:count==v,onSelected:(_)=>setState(()=>count=v))).toList()),
   const SizedBox(height:18),const Text('Вақти ҳар савол'),
   Wrap(spacing:8,children:[10,15,30,60].map((v)=>ChoiceChip(label:Text('$v сония'),selected:seconds==v,onSelected:(_)=>setState(()=>seconds=v))).toList()),
   const SizedBox(height:24),
   FilledButton.icon(onPressed:()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>QuizScreen(subject:widget.subject,questionPool:widget.questionPool,questionCount:count,secondsPerQuestion:seconds))),icon:const Icon(Icons.play_arrow),label:const Text('Оғози тест')),
  ]));
}
class QuizScreen extends StatefulWidget {
 final String subject;final List<Question> questionPool;final int questionCount,secondsPerQuestion;
 const QuizScreen({super.key,required this.subject,required this.questionPool,this.questionCount=10,this.secondsPerQuestion=15});
 @override State<QuizScreen> createState()=>_QuizScreenState();
}
class _QuizScreenState extends State<QuizScreen>{
 late List<Question> quiz;int index=0,score=0;int? selected;bool answered=false;late int seconds;Timer? clock;
 @override void initState(){super.initState();quiz=List<Question>.of(widget.questionPool)..shuffle();quiz=quiz.take(widget.questionCount.clamp(1,widget.questionPool.length)).toList();seconds=widget.secondsPerQuestion;_startClock();}
 @override void dispose(){clock?.cancel();super.dispose();}
 void _startClock(){clock?.cancel();seconds=widget.secondsPerQuestion;clock=Timer.periodic(const Duration(seconds:1),(t){if(!mounted||answered){t.cancel();return;}if(seconds<=1){t.cancel();setState(()=>seconds=0);choose(-1);}else{setState(()=>seconds--);}});}
 void choose(int n){if(answered)return;clock?.cancel();setState((){selected=n;answered=true;if(n==quiz[index].correct)score++;});}
 void next(){if(index==quiz.length-1){showDialog(context:context,barrierDismissible:false,builder:(_)=>AlertDialog(title:const Text('Натиҷаи тест'),content:Text('Холи ту: $score аз ${quiz.length}'),actions:[FilledButton(onPressed:(){Navigator.pop(context);Navigator.pop(context);},child:const Text('Анҷом'))]));}else{setState(()=>index++);_startClock();}}
 @override Widget build(BuildContext context){final q=quiz[index];return Scaffold(appBar:AppBar(title:Text(widget.subject),actions:[Padding(padding:const EdgeInsets.only(right:16),child:Center(child:Text('${index+1}/${quiz.length}')))]),body:ListView(padding:const EdgeInsets.all(18),children:[
 LinearProgressIndicator(value:(index+1)/quiz.length),const SizedBox(height:14),
 Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:seconds<=5?const Color(0xFFFFE1E1):const Color(0xFFE5F0E7),borderRadius:BorderRadius.circular(14)),child:Row(children:[Icon(Icons.timer,color:seconds<=5?Colors.red:green),const SizedBox(width:8),Text('Вақти боқимонда: $seconds сония',style:TextStyle(fontWeight:FontWeight.bold,color:seconds<=5?Colors.red:green))])),
 const SizedBox(height:18),Text(q.subject.toUpperCase(),style:const TextStyle(color:green,fontWeight:FontWeight.bold)),Text(q.question,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w900)),
 ...List.generate(q.answers.length,(i){final good=i==q.correct,chosen=i==selected;final bg=answered&&good?const Color(0xFFD9EBDD):answered&&chosen?const Color(0xFFFFDADA):Colors.white;return Card(color:bg,child:ListTile(leading:CircleAvatar(backgroundColor:answered&&good?green:answered&&chosen?Colors.red:const Color(0xFFE6EDE5),child:Text(String.fromCharCode(65+i),style:TextStyle(color:answered&&(good||chosen)?Colors.white:green))),title:Text(q.answers[i]),trailing:answered&&good?const Icon(Icons.check_circle,color:green):answered&&chosen?const Icon(Icons.cancel,color:Colors.red):null,onTap:()=>choose(i)));}),
 if(answered)...[Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:selected==q.correct?const Color(0xFFE5F0E7):const Color(0xFFFFE1E1),borderRadius:BorderRadius.circular(12)),child:Text(selected==q.correct?'Дуруст!':'Нодуруст. Ҷавоби дуруст: ${q.answers[q.correct]}',style:TextStyle(fontWeight:FontWeight.bold,color:selected==q.correct?green:Colors.red))),Text(q.explanation),FilledButton(onPressed:next,child:Text(index==quiz.length-1?'Натиҷаро дидан':'Саволи навбатӣ'))]
 ]));}
}
class ProgrammingTrack {final String name,level,description,example;const ProgrammingTrack(this.name,this.level,this.description,this.example);}
const programmingTracks=<ProgrammingTrack>[
 ProgrammingTrack('Python','Оғозкунанда','Синтаксиси сода, тағйирёбандаҳо, шартҳо, даврҳо ва функсияҳо.','print("Салом")'),
 ProgrammingTrack('C++','Оғозкунанда','Навъҳои маълумот, cin/cout, шартҳо, даврҳо ва функсияҳо.','#include <iostream>\\nusing namespace std;\\nint main(){ cout << "Salom"; }'),
 ProgrammingTrack('Java','Оғозкунанда','Синфҳо, методҳо, навъҳои маълумот ва барномаҳои JVM.','System.out.println("Salom");'),
 ProgrammingTrack('JavaScript','Оғозкунанда','Тағйирёбандаҳо, функсияҳо, DOM ва барномаҳои веб.','console.log("Salom");')
];
class ProgrammingPathsScreen extends StatelessWidget {const ProgrammingPathsScreen({super.key});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Забонҳои барномасозӣ')),body:ListView(padding:const EdgeInsets.all(16),children:[const Text('Роҳҳои омӯзиш',style:TextStyle(fontSize:22,fontWeight:FontWeight.w900)),const Text('Ҳар курсро аз қадамҳои хурд омӯз: дарс, мисол, машқ ва санҷиш.'),const SizedBox(height:12),...programmingTracks.map((track)=>Card(color:Colors.white,child:ListTile(leading:const CircleAvatar(child:Icon(Icons.code)),title:Text(track.name),subtitle:Text(track.description),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>TrackLessonsScreen(track:track))))))]));}
class TrackLessonsScreen extends StatelessWidget {final ProgrammingTrack track;const TrackLessonsScreen({super.key,required this.track});@override Widget build(BuildContext context){final lessons=track.name=='Python'?pythonLessons:track.name=='C++'?cppLessons:track.name=='Java'?javaLessons:jsLessons;return Scaffold(appBar:AppBar(title:Text(track.name)),body:ListView.builder(itemCount:lessons.length,itemBuilder:(context,i){final l=lessons[i];return Card(color:Colors.white,child:ListTile(leading:CircleAvatar(child:Text('${i+1}')),title:Text(l.title),subtitle:Text(l.group),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>LessonDetail(lesson:l)))));}));}}
const cppLessons=<Lesson>[Lesson('Намоиши матн','Асосҳо','cout барои баровардани маълумот истифода мешавад.','#include <iostream>\\nusing namespace std;\\nint main(){ cout << "Salom"; return 0; }','Барномаи чопи номи худро навис.'),Lesson('Ворид кардани адад','Вуруд','cin маълумотро аз клавиатура мегирад.','int x; cin >> x; cout << x;','Ду ададро гирифта ҷамъ кун.'),Lesson('Шарт if','Идоракунӣ','if шарти мантиқиро месанҷад.','if (x > 0) cout << "Musbat";','Мусбат ё манфӣ будани ададро ёб.'),Lesson('Даври for','Даврҳо','for такрори амалҳоро иҷро мекунад.','for(int i=1;i<=5;i++) cout << i;','Ададҳои 1 то 10-ро чоп кун.'),Lesson('Функсия','Функсияҳо','Функсия қисми такроршавандаи код аст.','int add(int a,int b){ return a+b; }','Функсияи square соз.')];
const javaLessons=<Lesson>[Lesson('Чопи матн','Асосҳо','System.out.println маълумотро чоп мекунад.','class Main { public static void main(String[] args) { System.out.println("Salom"); } }','Номи худро чоп кун.'),Lesson('Тағйирёбандаҳо','Асосҳо','int адади бутун, double касрӣ, String матн.','int age=18; String name="Ali";','Се навъи тағйирёбанда соз.'),Lesson('Шарт if','Идоракунӣ','if шарти мантиқиро месанҷад.','if(age>=18){ System.out.println("Adult"); }','Синну солро санҷ.'),Lesson('Даври for','Даврҳо','for кодро чанд маротиба иҷро мекунад.','for(int i=1;i<=5;i++){ System.out.println(i); }','1 то 10-ро чоп кун.'),Lesson('Методҳо','Функсияҳо','Метод амалро гурӯҳбандӣ мекунад.','static int add(int a,int b){ return a+b; }','Методи square навис.')];
const jsLessons=<Lesson>[Lesson('Чопи маълумот','Асосҳо','console.log маълумотро дар консол мебарорад.','console.log("Salom");','Номи худро чоп кун.'),Lesson('Тағйирёбандаҳо','Асосҳо','let барои қимати тағйирёбанда ва const барои доимӣ.','let age=18; const name="Ali";','Тағйирёбандаи city соз.'),Lesson('Шарт if','Идоракунӣ','if блокро ҳангоми ҳақ будани шарт иҷро мекунад.','if(age>=18){ console.log("Adult"); }','Ададро мусбат ё манфӣ санҷ.'),Lesson('Даври for','Даврҳо','for амалро такрор мекунад.','for(let i=1;i<=5;i++){ console.log(i); }','1 то 10-ро чоп кун.'),Lesson('Функсияҳо','Функсияҳо','function функсия месозад.','function add(a,b){ return a+b; }','Функсияи square соз.')];
class PdfReader extends StatelessWidget {
 final String path,title;
 const PdfReader({super.key,required this.path,required this.title});
 @override Widget build(BuildContext context)=>Scaffold(
  appBar:AppBar(title:Text(title)),
  body:PdfViewer.file(path),
 );
}

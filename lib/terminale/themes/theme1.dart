
import '../../model_des_chapitres.dart';
import '../../widgets/env_widget.dart';

Chapter theme1() {
  return Chapter(
    title: 'Thème 1 :  Limites',
    description: 'Compléments sur les outils de calcul de  limites.',
    summary: [
      const Section('I - Limite d\'une fonction composée'),
      const EnvWidget(envTitle: " Propriété", envEnonce: [
        r''' Soient $a$ , b  et  $c$ dés réels ou  $+\infty $ ou $-\infty $.''',
        r''' $\text{Si}\;  \lim_{x \to a}f(x)=b \;\; \text{et}  \;\;  \lim_{x \to b}g(x)=c \;\; \text{alors} \;\;  \lim_{x \to a}(f(x))=c$''',
        ]),
      const Exemple(exempleTitle: "Exemple", exempleEnonce: [
        r''' $\text{Calculer}\; \lim_{x \to +\infty} \cos\left(\frac{\pi x}{2x+1}\right)$'''
        r''' $ \text{La fonction} \; x \mapsto \cos\left(\frac{\pi x}{2x+1}\right)$ est la composée $ g\circ f\; $  où $\; f: x\mapsto\frac{\pi x}{2x+1}$  et $g: x \mapsto \cos x $'''
        r''' $\lim_{x \to +\infty} \frac{\pi x}{2x+1}= \lim_{x \to +\infty} \frac{\pi x}{2x }=\frac{\pi }{2} \;\; \text{et }\;\; \lim_{x \to \frac{\pi }{2}} \cos x=0$'''
        r''' $\text{Donc}\; \lim_{x \to +\infty} \cos\left(\frac{\pi x}{2x+1}\right)=0$'''
      ]),
      const Remarque(remarqueTitle: 'Remarque', remarqueEnonce: [
        r''' En pratique pour calculer $\lim_{x \to a}g\left(f(x)\right) $ on peut faire  un changement de variable en posant par exemple   $X=f(x) $  et la limite devient  $\lim_{X \to b}g(X)$.''',
        r''' L’objectif du changement de variable dans un calcul de limites lorsqu’on est en présence d’une forme indéterminée(FI), est de se ramener à une limite connue (limite usuelle ou limite déjà calculée)''',
      ]),
      const Exemple(exempleTitle: "Exemple", exempleEnonce: [
        r''' $\text{Pour calculer }\; \lim_{x \to +\infty} x\sin \left(\frac{\pi}{x}\right)$'''
        r''' $ \text{On peut poser } \; X=\frac{\pi }{x}$  et la limite devient :'''
        r''' $\lim_{X\to 0} \pi\frac{\sin X }{X}=\pi $'''
        r''' $\text{Donc}\; \lim_{x \to +\infty} x\sin \left(\frac{\pi}{x}\right)=\pi$'''
      ]),
      const Section( 'II - Théorèmes de comparaison'),
      const EnvWidget(
       envTitle: "Théorème 1",
        envEnonce: [
          r''' Soit $\;f \;$ et $\;g \;$  deux fonctions telles que $\;   f(x)\leq g(x) $.''',
          r''' $ \bullet \;\; \text{Si}\; \; \lim_{x \to a}{f(x)} =+\infty \;\; \text{ alors} \;\; \lim_{x \to a}{g(x)} =+\infty$''',
          r''' $\bullet \;\; \text{Si}\;\;  \lim_{x \to a}{g(x)} =-\infty \;\; \text{ alors }\;\; \lim_{x \to a}{f(x)} =-\infty$'''
        ],
      ),
      const EnvWidget(
         envTitle: "Théorème 2 (ou théorème  des gendarmes)",
          envEnonce: [
            r''' Soient  $\; f  , \; g  \; $  et  $ \; h \;$  trois fonctions et  $\;l \;$ un réel telles que  $ \; h(x)\leq f(x) \leq g(x).$''',
            r''' $ \text{Si}\;  \; \lim_{x \to a}{h(x)} =\lim_{x \to a}{g(x)}=l  \;\; \text{alors} \;\; \lim_{x \to a}{f(x)} =l$''',
          ]),
      const EnvWidget(envTitle: "Théorème 3", envEnonce: [
        r'''  Soit $\;  f \; $ et $\; g \;$  deux fonctions et $\; l  \; $  un réel telles que $\;\left|f(x)-l\right| \leq g(x).$''',
        r'''  $\bullet \;\;  \text{Si }\; \;\lim_{x \to a}{g(x)} =0 \;\; \text{ alors}\; \; \lim_{x \to a}{f(x)} =l$''',
      ]),
      const Section( 'III - Utilisation de la dérivée'),
      const EnvWidget(
          envTitle: "Théorème",
          envEnonce: [
            r''' $ \text{Si} \;\lim_{x \to a}{f^{\prime}(x)} =l\; \text{ (fini ou infini)}\;$   alors $  \; \lim_{x \to a}{\frac{f(x)-f(a)}{x-a}} =l$'''
          ]),
    ],
    exercises: r'''
        $  \textbf{\color{Green} Exercice 1} $\n
      Étudier les limites suivantes.\n
 $ 1) \; \lim_{x \to +\infty}{\sin \frac{\pi}{x}}$\n
 $ 2) \; \lim_{x \to \infty}{x\sin \frac{\pi}{x}}$\n
 $ 3) \; \lim_{x \to -\infty}{\sqrt{\frac{2x^2}{1-x}}}$\n
$ 4) \; \lim_{x \to+\infty}\left(x-\sqrt{x}+\frac{1}{x}\right)^3$\n
 $ 5) \; \lim_{x \to +\infty} \; x\left(\sqrt{\frac{x}{x+1}-1}\right)$\n\n
 $  \textbf{\color{Green} Exercice 2} $\n
        Calculer la limite suivante.\n
       $ 1) \lim_{x \to 0} \frac{\sqrt{x+4}-2}{x}$ \n
       En déduire :
        $$ 2) \lim_{x \to \frac{\pi}{2}} \frac{\sqrt{4+\cos x}-2}{\cos x}$$
       $$ 3) \lim_{x \to \frac{\pi}{2}} \frac{\sqrt{4+\sin x}-2}{ x}$$\n
        $  \textbf{\color{Green} Exercice 3} $\n
        On considère la fonction $ f $ définie sur $ [2,\;+\infty[ $ par $ f(x)=\frac{3x+\sin x}{x-1} $\n
Montrer que , pour tout $ x\geq 2 $ ,  $ \;\left |f(x) -3\right | \leq \frac{4}{x-1}$.\n En déduire la limite de  $ f $ en $ +\infty?.$\n\n
 $ \textbf{\color{Green} Exercice 3} $\n
 Soit  la fonction $ f $ définie par :  $ f : x\mapsto x^2 \sin\left(\frac{1}{x}\right)+1\,\;$ $ \forall x\in\mathbb{R}^{\ast} $\n\n
1)  Montrer que  $ \forall x\in\mathbb{R}^{\ast} \;\;$  $ 1 -x^2\leq  f(x) \leq  1  +x^2$\n\n
2) En déduire :\n\n
 a) $ \lim_{x \to 0}{f(x)}$\n  b) $ \lim_{x \to +\infty}{\frac{f(x)}{x^3}}$\n  c)  $ \lim_{x \to 0}{\frac{f(x)-1}{x}}$.\n\n
   $  \textbf{\color{Green} Exercice 4} $\n
   Soi  $ f $  une fonction  définie sur $\mathbb{R}\setminus\{-1\} $ telle que: $ \lim_{x \to -\infty}f(x)=0 $,  $ \lim_{x \to +\infty}f(x)=1$,  $ \lim_{x \to -1^{-}}f(x)=+\infty $  et  $ \lim_{x \to -1^{+}}f(x)=-\infty $. 

1) Interpréter graphiquement ces  limites.\n
2)  En déduire   les limites suivantes.\n
a)  $ \lim_{x \to+\infty}\; f\left(\sqrt{x}\right)$\n
b)  $ \lim_{x \to   +\infty}\;\;f\left(-1+\frac{1}{x}\right)$\n
c) $ \lim_{x \to 0^{-}}\;\;f\left(\frac{1}{x}\right)$\n
d)  $ \lim_{x \to -\infty}\;\;\left(\frac{f(x)-1}{2f(x)+1}\right)^2$\n\n
$  \textbf{\color{Green} Exercice 5} $\n
Étudier les limites suivantes.\n
$ 1) \;\lim_{x \to 1}\;\frac{x^{10}-1}{x-1} $\n
$2)\;  \lim_{x \to -1} \; \frac{x\sqrt{x+2}+1}{x+1}$\n
$ 3)\: \lim_{x \to  frac{\pi}{6}} \; \frac{2\sin x-1}{6x-\pi}$\n
 $ 4)\;  \lim_{x \to 0} \; \frac{\cos^5 x+\sin 2x-1}{x} $ 
 ''',
    solutions: r'''
     $  \textbf{\color{Purple} Exercice 1} $ limites
    ''',
  );
}

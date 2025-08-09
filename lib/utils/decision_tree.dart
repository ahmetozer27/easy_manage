class DecisionTree {

  static Map<String, dynamic> decisionTree = {
    "decisionTree": {
      "lowRisk": {
        "lowDebt": {
          "lowIncome": {
            "highInflation": [
              "Düşük riskli yatırımlar tercih edin. Altın ve döviz gibi güvenli varlıklara yönelin.",
              "Düşük gelirle bütçenizi sıkı tutarak birikim yapmaya çalışın."
            ],
            "mediumInflation": [
              "Sabit mevduat hesapları gibi düşük riskli araçlara yatırım yapabilirsiniz.",
              "Harcama alışkanlıklarınızı gözden geçirin ve gereksiz giderlerden kaçının."
            ],
            "lowInflation": [
              "Devlet tahvilleri ve sabit getirili fonlar ile yatırım yaparak portföyünüzü çeşitlendirin."
            ]
          },
          "mediumIncome": {
            "highInflation": [
              "Döviz veya altın birikimi yaparak enflasyona karşı korunabilirsiniz.",
              "Birikimlerinizi birikim fonlarında değerlendirebilirsiniz."
            ],
            "mediumInflation": [
              "Düşük riskli fonlara yatırım yapın ve her ay belirli bir miktar tasarruf yapmaya odaklanın."
            ],
            "lowInflation": [
              "Sabit getirili araçların yanı sıra, düşük riskli yatırım fonlarını da tercih edebilirsiniz."
            ]
          },
          "highIncome": {
            "highInflation": [
              "Enflasyona karşı altın ve dövize yönelmek iyi bir tercih olabilir.",
              "Yüksek getirili sabit getirili fonları da değerlendirin."
            ],
            "mediumInflation": [
              "Karma fonlar ve temettü hisseleri gibi düşük riskli, gelir getiren araçları düşünebilirsiniz."
            ],
            "lowInflation": [
              "Yüksek gelirle düşük riskli araçlara yatırımlar yaparak güvenli bir birikim oluşturabilirsiniz."
            ]
          }
        },
        "highDebt": {
          "lowIncome": {
            "highInflation": [
              "Borçlarınızı öncelikli olarak ödeyin ve düşük riskli varlıklarla yatırım yaparak borçlarınızı azaltmaya çalışın."
            ],
            "mediumInflation": [
              "Borçları ödeme planına alarak sabit gelir sağlayan yatırımlar yapabilirsiniz."
            ],
            "lowInflation": [
              "Kredi borçlarınızı hızla ödeyebilmek için düşük riskli yatırımlar yapın."
            ]
          },
          "mediumIncome": {
            "highInflation": [
              "Enflasyona karşı altın ve döviz yatırımlarıyla birikim yapın ve borçlarınızı azaltmaya çalışın."
            ],
            "mediumInflation": [
              "Yüksek faizli mevduat hesaplarına yatırım yaparak borçlarınızı azaltın."
            ],
            "lowInflation": [
              "Portföyünüzü çeşitlendirerek hem borçlarınızı ödeme planına alabilirsiniz hem de yatırımlar yapabilirsiniz."
            ]
          },
          "highIncome": {
            "highInflation": [
              "Borçları hızlıca ödeyebilmek için döviz ve altın gibi enflasyona karşı koruyucu yatırımlar yapabilirsiniz."
            ],
            "mediumInflation": [
              "Yüksek gelirle borç ödemesini hızlandırabilir, sabit getirili fonlarda yatırımlar yapabilirsiniz."
            ],
            "lowInflation": [
              "Yüksek gelirle borç ödemelerini hızlandırarak uzun vadede daha yüksek getiri sağlayan yatırım fonlarına yönelmeniz faydalı olabilir."
            ]
          }
        }
      },
      "mediumRisk": {
        "lowDebt": {
          "lowIncome": {
            "highInflation": [
              "Daha yüksek riskli döviz yatırımları veya kısa vadeli tahviller tercih edilebilir.",
              "Enflasyona karşı koruma sağlamak için portföyünüzü çeşitlendirebilirsiniz."
            ],
            "mediumInflation": [
              "Endeks fonları gibi düşük maliyetli, riskli yatırım araçlarını düşünebilirsiniz."
            ],
            "lowInflation": [
              "Birikimlerinizi hisse senetlerine yönlendirerek yüksek gelir elde edebilirsiniz."
            ]
          },
          "mediumIncome": {
            "highInflation": [
              "Endeks fonları ve döviz gibi yatırımlar ile enflasyona karşı korunma sağlanabilir.",
              "Riskli yatırımlara yönelebilir, ancak portföyünüzü çeşitlendirebilirsiniz."
            ],
            "mediumInflation": [
              "Portföyünüzde hem riskli hem de düşük riskli araçlar barındırarak daha dengeli bir yaklaşım izleyebilirsiniz."
            ],
            "lowInflation": [
              "Yüksek potansiyelli hisse senetlerine yatırım yaparak gelir artışı sağlayabilirsiniz."
            ]
          },
          "highIncome": {
            "highInflation": [
              "Hisse senetleri ve döviz gibi daha riskli araçlar ile portföyünüzü çeşitlendirin.",
              "Hedeflerinize yönelik stratejik bir portföy kurun."
            ],
            "mediumInflation": [
              "Riskli fonlara yatırım yaparak, döviz ve ETF'ler ile çeşitlendirilmiş bir portföy oluşturun."
            ],
            "lowInflation": [
              "Hisse senetleri ve teknoloji hisseleri gibi yüksek getirili yatırımlara yönelerek gelir elde edin."
            ]
          }
        },
        "highDebt": {
          "lowIncome": {
            "highInflation": [
              "Borç ödemek önceliğiniz olmalı, düşük riskli yatırımlarla borçlarınızı azaltın."
            ],
            "mediumInflation": [
              "Yatırım yapmadan önce borçları ödeme planınıza almanız daha uygun olacaktır."
            ],
            "lowInflation": [
              "Borçlarınızı hızla ödemek için daha riskli araçlardan kaçının ve düşük riskli yatırımlara yönelin."
            ]
          },
          "mediumIncome": {
            "highInflation": [
              "Altın ve döviz gibi güvenli yatırım araçlarına yönelin ve borçlarınızı ödeme stratejisi oluşturun."
            ],
            "mediumInflation": [
              "Riskli yatırımlar yerine sabit gelirli fonlarla borçlarınızı daha hızlı ödeyebilirsiniz."
            ],
            "lowInflation": [
              "Borçlarınızı hızla ödeyebilmek için güvenli yatırım araçlarına yönelin."
            ]
          },
          "highIncome": {
            "highInflation": [
              "Döviz ve altına yatırım yaparak enflasyona karşı korunabilir, aynı zamanda borçları ödeyebilirsiniz."
            ],
            "mediumInflation": [
              "Riskli yatırımlarla borçlarınızı ödeme sürecini hızlandırabilirsiniz."
            ],
            "lowInflation": [
              "Hedeflerinize göre yüksek getirili yatırımlar yaparak borçlarınızı azaltabilirsiniz."
            ]
          }
        }
      },
      "highRisk": {
        "lowDebt": {
          "lowIncome": {
            "highInflation": [
              "Yüksek riskli döviz ve hisse senetleri ile enflasyona karşı korunabilir, daha hızlı kazanç sağlanabilir.",
              "Portföyünüzü çeşitlendirerek daha büyük kazançlar hedefleyebilirsiniz."
            ],
            "mediumInflation": [
              "Riskli tahviller ve yüksek getiri sağlayan hisse senetlerine yönelerek portföyünüzü büyütebilirsiniz."
            ],
            "lowInflation": [
              "Genç şirketlere yatırım yaparak hızlı büyüme potansiyeli olan hisseler tercih edilebilir."
            ]
          },
          "mediumIncome": {
            "highInflation": [
              "Kripto para ve diğer yüksek volatiliteye sahip varlıklara yatırım yaparak büyük kazançlar hedefleyebilirsiniz.",
              "Portföyünüzü çeşitlendirerek risklerinizi azaltabilirsiniz."
            ],
            "mediumInflation": [
              "Riskli yatırım fonları ve hisse senetleri ile yüksek gelir elde edebilirsiniz."
            ],
            "lowInflation": [
              "Riskli ancak yüksek getirili yatırımlar ile uzun vadede büyük kazançlar elde edebilirsiniz."
            ]
          },
          "highIncome": {
            "highInflation": [
              "Kripto paralar ve teknoloji hisseleri gibi volatiliteye açık varlıklarla yatırım yaparak büyük kazançlar sağlayabilirsiniz.",
              "Büyük teknoloji şirketlerine yatırım yaparak uzun vadede güçlü bir portföy oluşturabilirsiniz."
            ],
            "mediumInflation": [
              "Riskli yatırımlara yönelebilir ve döviz, hisse senetleri ile kazanç sağlayabilirsiniz."
            ],
            "lowInflation": [
              "Yeni nesil teknoloji ve sağlık sektörüne yatırım yaparak hızlı büyüyen şirketlerden faydalanabilirsiniz."
            ]
          }
        },
        "highDebt": {
          "lowIncome": {
            "highInflation": [
              "Borçlarınızı öncelikli olarak ödeyin. Yüksek riskli yatırımlarla kazanç sağlarken borçlarınızı azaltmaya çalışın."
            ],
            "mediumInflation": [
              "Riskli yatırımları takip ederken, borçları ödeme stratejisi oluşturabilirsiniz."
            ],
            "lowInflation": [
              "Yüksek riskli yatırımlarla kazanç sağlarken, borçlarınızı birikim fonlarına yatırarak azaltabilirsiniz."
            ]
          },
          "mediumIncome": {
            "highInflation": [
              "Yüksek riskli döviz yatırımları ve kripto paralar ile kazanç sağlarken borçlarınızı ödeme sürecinizi hızlandırabilirsiniz."
            ],
            "mediumInflation": [
              "Riskli yatırımlar ve yüksek getiri sağlayan fonlarla borçlarınızı azaltabilir ve büyüme elde edebilirsiniz."
            ],
            "lowInflation": [
              "Hızlı büyüyen şirketlerin hisse senetlerine yatırım yaparak kazanç sağlayabilir, borçlarınızı ödeyebilirsiniz."
            ]
          },
          "highIncome": {
            "highInflation": [
              "Büyük volatiliteye sahip varlıklara yatırım yaparak enflasyona karşı korunabilir ve borçlarınızı ödeyebilirsiniz."
            ],
            "mediumInflation": [
              "Yüksek getiri sağlayan yatırımlar ile borçları ödeme sürecinizi hızlandırabilirsiniz."
            ],
            "lowInflation": [
              "Yüksek riskli yatırımlar ile büyüme sağlarken, borçlarınızı hızlıca ödeyebilirsiniz."
            ]
          }
        }
      }
    }
  };


}
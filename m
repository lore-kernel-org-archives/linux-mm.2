Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52CAD606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 11:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cloud-native-everything.com header.i=@cloud-native-everything.com header.a=rsa-sha256 header.s=resend header.b=kPZF2ftJ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=ifutJ+rQ
Received: by kanga.kvack.org (Postfix)
	id 48FAB6B05B2; Sat, 26 Dec 2026 06:29:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 440C76B05B3; Sat, 26 Dec 2026 06:29:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32FD56B05B4; Sat, 26 Dec 2026 06:29:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0A3B76B05B2
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 06:29:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D054080287
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:29:28 +0000 (UTC)
X-FDA: 85585913616.06.8E13ED2
Received: from a3-24.smtp-out.eu-west-1.amazonses.com (a3-24.smtp-out.eu-west-1.amazonses.com [54.240.3.24])
	by imf12.hostedemail.com (Postfix) with ESMTP id 223F640005
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:29:27 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=cloud-native-everything.com header.s=resend header.b=kPZF2ftJ;
	dkim=pass header.d=amazonses.com header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=ifutJ+rQ;
	dmarc=pass (policy=none) header.from=cloud-native-everything.com;
	spf=pass (imf12.hostedemail.com: domain of 010201a2b21cdbc3-311bb76f-c716-4170-85e7-b0e2d84c17bc-000000@send.cloud-native-everything.com designates 54.240.3.24 as permitted sender) smtp.mailfrom=010201a2b21cdbc3-311bb76f-c716-4170-85e7-b0e2d84c17bc-000000@send.cloud-native-everything.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798284567;
	b=qywvtAJBe/pxy8ZPmvrPfHTNlJelYR5aq9sG7y/b8bA70k2fdRq8dtrmnBR4a1e/+JSqi/
	xhNm72cEMXQ7Lym/ZZ/Zqeeo3aXQ2inEzdbXPr6ck6SOOMDA1cCxzAyZ9pjxuxKpCjt8z2
	ktb+cEO7OtWzMeVEQQ5qaEoiFWNNQR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798284567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ReBe2WIaO/tp0i9i3hU230uatvRbe7ybGdc+6IK7/Iw=;
	b=NXNoLq2L67bGoIGxEfq0kZcODHK6qv/ANx7CktRJGICn3oiZVLoseabF+PcOncl0wu4M1I
	AsTE8AZZgLP1pifWfvT9mWaupv6v+DYuDofQNACtUhr2GEW0K1XqAL1bkDI6GLFasPEn61
	hi1bxv4Yz2H9Q4/vf2Y3zOkDAXK+qTM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=cloud-native-everything.com header.s=resend header.b=kPZF2ftJ;
	dkim=pass header.d=amazonses.com header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=ifutJ+rQ;
	dmarc=pass (policy=none) header.from=cloud-native-everything.com;
	spf=pass (imf12.hostedemail.com: domain of 010201a2b21cdbc3-311bb76f-c716-4170-85e7-b0e2d84c17bc-000000@send.cloud-native-everything.com designates 54.240.3.24 as permitted sender) smtp.mailfrom=010201a2b21cdbc3-311bb76f-c716-4170-85e7-b0e2d84c17bc-000000@send.cloud-native-everything.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=cloud-native-everything.com; t=1798284565;
	h=From:To:Subject:Message-ID:Date:MIME-Version:Content-Type;
	bh=igE3GYrMYSnU8Jg0J2ZGSfiaRAAdkD65lDkJwsCeGLg=;
	b=kPZF2ftJDDojH+DTM+E2gn4D4EnSoxtAXdJRILe3koqyinxwAeeifKSaw8ZKxdvu
	kQU4vzttL9ccRhfEXJ5xprxb1KJkAdCd0LQl8zyAKJYI+LZeRXS4TM6kgD9wbrUaaeS
	gKZVCF2GlbjSKXo7LF7V1w1IVgyI3nqOjefzH+oY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1798284565;
	h=From:To:Subject:Message-ID:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=igE3GYrMYSnU8Jg0J2ZGSfiaRAAdkD65lDkJwsCeGLg=;
	b=ifutJ+rQoiSS4f2P+4+3KNUasEaY6zNzF5RAxPh/Qqa2luqHwj9x2+IVW1m62IjX
	pdX+WS4Pe28k0paTDU3ZhhcWImXbD6QHyZYLUwjvTm1S6gQCNRqQCjIhUvX7YlMz/ik
	+yCk1AWaq2i1I18epxVeRzrnyV1sc+diPLStaxwk=
From: Sophie Schmitt <contact@cloud-native-everything.com>
To: linux-mm@kvack.org
Subject: =?UTF-8?Q?Rollin_Jean_Pierre_a_=C3=A9t=C3=A9_s?=
 =?UTF-8?Q?=C3=A9lectionn=C3=A9e_pour_d=C3=A9velopp?=
 =?UTF-8?Q?er_ses_avis_Google?=
Message-ID: <010201a2b21cdbc3-311bb76f-c716-4170-85e7-b0e2d84c17bc-000000@eu-west-1.amazonses.com>
Date: Sat, 26 Dec 2026 11:29:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary="--_NmP-cd7aaa6445a484de-Part_1"
Feedback-ID: :1.eu-west-1.AEOGYN60ckkNygvjgG22pMglg8dFTJGiutgrDPTldh7UqZeZuSg5qe02Dor0coT9RxIA2PlPmnRr0dn+CMnmSZQw30ck5OlqQKFRnv5Q1S73XhyQyVTXyD/IqBeJmlGNyqAfzL5N4XR9u/3KM1i6YFu1jv+7K2tYC1Kc58Z/TFU=:1.eu-west-1.KEYBhYy5skZtLAf2ooWkoQwfhj0g1VAvm2T4fzvEpSk=:AmazonSES
X-SES-Outgoing: 2026.12.26-54.240.3.24
X-Rspamd-Queue-Id: 223F640005
X-Stat-Signature: y659tu6a5je6huu8fy74t5jksbifden1
X-Rspam-User:
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNWANTED_LANGUAGE_BODY
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798284567-790335
X-HE-Meta: U2FsdGVkX18pomRftTDnxX3qnrgnYef1vRN+A+KYOmeN5FeLeEmS93QibOwJo6RnTlsDLqdz5PouwjC3O0GIJ2yilWLGmzfl8I3OgPX/5Xs9RnTYH/yvzI24ZzH66wnkqFS0mnhgRqECZy9xCB3YocUxRrTEL94MK9k7Vzv6OTSx+7HyYH+pUYo4WDpi1H0Jl7qTpW95zefowRFC6+MPSfaASslZ9nFc55o+VpqRVCuRsRYa5xpI0gNelQURCDhYmQkKv7QAA+78rsp1hED33NS8VCfHpaOVXhRxkdW6PFiltnt9QL+lp7kJofzRe8mAb1+3SqwwIY4HS3cKcq3S1YEN4sRpKDfeaD01UcRVYUywy9XbyOZcsp8Oq9qn3UJmGAeYzcn58VsyuAilCDAkKwiZ5maea1lqxHTp7qo7AKyxYAv1cfrdE96vAwgY9JuztVDccQmHZpNyMNvGpzb+RHm8y0vzu0Mu8Ovdu5+4C0Ww0jBn+eCB62VkNEVPgiwboLug4aNE+Y7S1V6Gdxd3tjtwaHGcmMWnVW/T2JhrdDpUV+fA1KJXLl6aDe09i6OdzYkEeBSTSQE0ywSHVp3hHk/zfj6hG1Dn+iohWifConqlP0TpiXI0vOTcNoz2+7t6DtVtXPbSabEllycGWKTXsTwXSW/qPx4eF9AuuHHqrnd//rFcs3mkr9sXE/0KDyU9x0Da/ouRMpwhdBNLbIkFczMG1E+prOBgox7YVGiHxYgpvKorzVwKPGA1TJxdy7RaiVUKT7TkRLvIFnDKHn96EIBsThWWJTTF8hZa64Rz8Zq3UteXpvDZ6I/CZ1zhvmqexJJUvFqRfFvqrmDZziMXyj/n1QHmAqrqj5dRDiPUXfbijRH4wasg8u7jQLt3WalAL3A4sufMkT89B7wBAmgDqtT3EmHDJo7oFuH4ToKBPMXW1t8cmwbTjhTR1YpSWNywylznLTlAC9N7N2zO7Fz
 Bo0ZJouC
 tN13W73j70ew/xELsQqNid4IjI0Hq3n9/O5vJHgKY+TMZQ6kcGfSWYad78hjjef9qTpYkSffGSOfh/Ynps3YqPTzXDA69ZTEOhfukoAWFmtmE5ySI1KTwEp7NSWrMwRH9KAz+H+5qEu/uaIZ/hcnauRdfb6B5tOSe/uqwkPpUTtivHvW3qI7WvjqwnR772Y7g2Ai04wjraz4wQ6ePIpn+vxcNd7/FiqkKh5eCXP2IEhulgMop+5/wXj9XwAVhdmk0uUvnKlZ+bOtP5lgDD/Ym5MVJL4RkNCXgeUOKyUf+QdyTAN5OXnBKFXtvE3GwkKNz9VYXZ1UlgFHfZ1cSJ2WymJvtAEEKsAqQ0dgKPB2wU61kh63FDj/1vxa581gHIJ6JWjreVrqssBcSaz+xLQf0BYMMxuXHCIqLec/9occ8XLdCwnqsusj7LS6HrtAphLlrAkxBBkmjjLnzpJ1ojpl1HV9DwXYavbgKuiIkmzN/YI5iU1iflgjF9By/Zx1YxPi8c/zh8rsJPtEfv5zKWx6kuyRBQO5/ZwjFZWG0UUEwOEmsQwXcqOcDvVIwXnW7wNqRaTX+mYEPcGOGS2FM6zZIWfpo1CDAga1TCShGWPIVUYbSZcRIW1tvnsiBKfbE+eRlw4mGH80DQJHWClXYqGdCiKu+21U5atLiVCiZjbyHU4UxZxxyN9U9/0Ub+2VR6VSkwk40xX/80ldkNbWfidgVdssalUgXElo7JdUldS698ptdz5OHfHwAAQ1EKekbECb6X6Nk+UJYBkAK125hfLlNJpKtc4gSr/mjHby/l69zznVzfxpbVTWOCD575LBSLnjBoitkNDtXogLAOPOYDPHZ51IMc0b9lKU/wEsWuP48K2W6bWPuMalvb2ldYhdqpZgueKkpCdC4i9XAD9fntFTFyVyZtRb3g5NUDfkl4WLR8FN6OyhfodbOhAf23tnbJNIqwPRp77Df0wvtai6oZP5FzzZ6ms46
 b26PXRdm
 W/fl+u9a99Tj7tOPsxU0UDZqCSWX6vva5i0769QxhP3N+NP/uLdCXYi5Zs/Ii6a/YQeS5rClEt3cTthrl604lmgw5pToD7hxUJEgnW5l/0jdIfF2dCfYjRGXjWYEbThv02NSkDIIe54f6Y3qC4b1X5Dwr7Ujruib6Z0mSHpQzCFJ6hS1wG6M0LGn0e9qfdLTQIHlYSW9KVzBw4WEWF8zN8a/em4hlwy8p3MrG+LoG+5YtZr0OF993YjXMVK82pfg2tawERBpOLEdlVZXvSNt5AS1Tw1kSoMnP4KDlU8Taliu78J1PfIUa5jUhoukuxBFgyRFV7AMZVZVE1fyatHnFLwzaqpOZRSg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

----_NmP-cd7aaa6445a484de-Part_1
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Bonjour,

Rollin Jean Pierre a =C3=A9t=C3=A9 choisie pour int=C3=A9grer le =
r=C3=A9seau local AvisVersa de Hareville.

Ce sont d=C3=A9j=C3=A0 plus de =
138 entreprises de Hareville qui s'entraident pour d=C3=A9velopper leur =
nombre d'avis 5 =C3=A9toiles sur Google.

Et si vous en faisiez partie ?

Pour d=C3=A9couvrir le r=C3=A9seau, votre premier avis Google 5 =
=C3=A9toiles est offert.

Recevoir mon avis 5 =C3=A9toiles : =
https://beylikduzubilgisyar.com/?utm_source=3Demail&utm_medium=3Dprospectio=
n&utm_campaign=3Davisversa_v3&utm_content=3DRecevoir mon avis 5 =
=C3=A9toiles&email=3Dlinux-mm%40kvack.org&nom=3DRollin%20Jean%20Pierre&acti=
vite=3Dentreprises%20de%20nettoyage&ville=3DHareville&telephone=3D03%2029%2=
008%2040%2030

=C3=80 bient=C3=B4t parmi nous !

Cordialement,

Sophie Schmitt
Fondateur de AvisVersa

---

Cet e-mail est destin=C3=A9 =
=C3=A0 linux-mm@kvack.org dans le cadre d'une prospection B2B =C3=A0 =
destination des entreprises. En application du R=C3=A8glement =
G=C3=A9n=C3=A9ral sur la Protection des Donn=C3=A9es (RGPD - R=C3=A8glement=
 UE 2016/679) et de la loi Informatique et Libert=C3=A9s du 6 janvier 1978 =
modifi=C3=A9e, vous b=C3=A9n=C3=A9ficiez d'un droit d'acc=C3=A8s, de =
rectification, d'effacement, d'opposition et de portabilit=C3=A9 de vos =
donn=C3=A9es personnelles. Les informations contenues dans ce message sont =
confidentielles et exclusivement r=C3=A9serv=C3=A9es =C3=A0 leur =
destinataire. Si vous l'avez re=C3=A7u par erreur, merci d'en informer =
l'exp=C3=A9diteur et de supprimer ce message. Pour vous d=C3=A9sinscrire, =
cliquez ici.
----_NmP-cd7aaa6445a484de-Part_1
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html>
<html lang=3D"fr">
<head>
  <meta name=3D"viewport" =
content=3D"width=3Ddevice-width, initial-scale=3D1.0">
  <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF-8">
  <title>Rollin Jean Pierre a =C3=A9t=C3=A9 s=C3=A9lectionn=C3=A9e pour =
d=C3=A9velopper ses avis Google</title>
</head>
<body =
style=3D"font-family:Arial, Helvetica, sans-serif;font-size:14px;color:#222=
;line-height:1.5;">

  <p>Bonjour,</p>

  <p><strong>Rollin Jean Pierre a =
=C3=A9t=C3=A9 choisie pour int=C3=A9grer le r=C3=A9seau local AvisVersa de =
Hareville.</strong></p>

  <p>Ce sont d=C3=A9j=C3=A0 plus de 138 =
entreprises de Hareville qui s'entraident pour d=C3=A9velopper leur nombre =
d'avis 5 =C3=A9toiles sur Google.</p>

  <p>Et si vous en faisiez partie ?=
</p>

  <p>Pour d=C3=A9couvrir le r=C3=A9seau, votre premier avis Google 5 =
=C3=A9toiles est offert.</p>

  <table role=3D"presentation" =
cellspacing=3D"0" cellpadding=3D"0" border=3D"0" style=3D"margin:20px 0;">
    <tr>
      <td>
        <a href=3D"https://beylikduzubilgisyar.com/?=
utm_source=3Demail&amp;utm_medium=3Dprospection&amp;utm_campaign=3Davisvers=
a_v3&amp;utm_content=3DRecevoir mon avis 5 =C3=A9toiles&email=3Dlinux-mm%40=
kvack.org&nom=3DRollin%20Jean%20Pierre&activite=3Dentreprises%20de%20nettoy=
age&ville=3DHareville&telephone=3D03%2029%2008%2040%2030"
           style=3D"display:inline-block;padding:12px =
32px;background:#1565c0;color:#ffffff;text-decoration:none;border-radius:6p=
x;font-weight:bold;font-size:14px;">
          Recevoir mon avis 5 =
=C3=A9toiles
        </a>
      </td>
    </tr>
  </table>

  <p>=C3=80 bient=C3=B4t parmi nous !</p>

  <p>Cordialement,</p>

  <p>
    Sophie Schmitt<br>
    Fondateur de AvisVersa
  </p>

  <footer>
    <p style=3D"font-size:12px;color:#888;text-align:left;line-height:1.=
5;">
      Cet e-mail est destin=C3=A9 =C3=A0 linux-mm@kvack.org dans le =
cadre d'une prospection B2B =C3=A0 destination des entreprises. En =
application du R=C3=A8glement G=C3=A9n=C3=A9ral sur la Protection des =
Donn=C3=A9es (RGPD - R=C3=A8glement UE 2016/679) et de la loi Informatique =
et Libert=C3=A9s du 6 janvier 1978 modifi=C3=A9e, vous b=C3=A9n=C3=A9ficiez=
 d'un droit d'acc=C3=A8s, de rectification, d'effacement, d'opposition et =
de portabilit=C3=A9 de vos donn=C3=A9es personnelles. Les informations =
contenues dans ce message sont confidentielles et exclusivement =
r=C3=A9serv=C3=A9es =C3=A0 leur destinataire. Si vous l'avez re=C3=A7u par =
erreur, merci d'en informer l'exp=C3=A9diteur et de supprimer ce message. =
Pour vous d=C3=A9sinscrire, <a href=3D"https://beylikduzubilgisyar.=
com/desinscription?email=3Dlinux-mm@kvack.org" style=3D"color:#1565c0;">cli=
quez ici</a>.
    </p>
  </footer>

</body>
</html>
----_NmP-cd7aaa6445a484de-Part_1--


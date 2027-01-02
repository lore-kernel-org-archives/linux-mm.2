Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96EDD606A685
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXIwPpTg
Received: by kanga.kvack.org (Postfix)
	id 255566B05B9; Sat,  2 Jan 2027 02:46:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 219886B05BC; Sat,  2 Jan 2027 02:46:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01E816B05BA; Sat,  2 Jan 2027 02:46:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF0C16B05B9
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:46:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 10EE9A7FC0
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:42 +0000 (UTC)
X-FDA: 85610753844.09.3EDA9DF
Received: from mail-ej2-f7.google.com (mail-ej2-f7.google.com [74.125.228.135])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2F8EB100003
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:40 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GXIwPpTg;
	spf=pass (imf14.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 74.125.228.135 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798876000;
	b=UiTyfPSXHx1gH2n3BMLRc8AJ4LPG/PUDhWs78YrTWPHi0Pl5yENIxIYKn+ot9n4YEsUtlA
	ypsqmgDMsYx/996BDgiPbglsvS0dnE++L9Nj0vztAYlaNhbkjSERwHGLTNZQHkZJjz+Fqd
	xAD+FvUOu+M2/7way1T89YUZaMzIzJA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798876000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=1cAsBYwhGnkY8mweEZcnyCOUMMQY6/RJRgUHXu7pAXE=;
	b=4q0h3k/0hLbJF6YC15/Fu12xd1Msj6UihhUh0oBYtAkMfJ7QGRsB5vdvCDDggshyyd03Wo
	IDa3BdRnO7f6yTcMStfFtop35j0iM5oIsiiqK3jMFJCZBhUiYjEafQNqAKFG45Exl51ZX3
	x386CLw47wnU56cox6aaZiqf4QT3LGw=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=GXIwPpTg;
	spf=pass (imf14.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 74.125.228.135 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej2-f7.google.com with SMTP id a640c23a62f3a-c5994662776so587445066b.1
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:46:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798875999; cv=none;
        d=google.com; s=arc-20260327;
        b=T45ZdRllxlFAAWxDaajnZPwy+0TYdro10UMU+34GWimT/bqU8RsH86kU/d469ASMBv
         ioA8nXhCKqi3bv3CSKhx0BQX9ETPKbYO0dWbyS3xx0g0DQl3EfqoPS6zW00XUVti/l4/
         JMyoCn9/QX8ZaI8O95mgPMxoWxuzkpaAUbTAXFZEuSoU4yQL+SVpH521EFI/QgQ6u17k
         YI8CdmMLeln8BZEMVYOq93s7/9zSPb/o88g0o2qaoN1hQtN1rVMSUNTyu2Pa7n7XfSDz
         2wEenHd+MFc/ljQ65sx5WKl/fcEGOWvDyymWjkoEp7BmYaBKzC/psEE8Wa+sVtpdf7a4
         KD5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1cAsBYwhGnkY8mweEZcnyCOUMMQY6/RJRgUHXu7pAXE=;
        fh=e+kQFBe1WOFj+uofRqSccv5ZU/iYbhoQkUYyXXw8B68=;
        b=dh7Xh1PQ9YUl2G4K0Zy/hYOHViTkaEvc4aVeK0c4cpMi3uwABTicQinN7VbyrUARt3
         QRE7s77k1bYcAh9y9285j/0wv1WBN9n20CIGRVduCReq7PQww6Iw+wdxPkU0hEaHNnG2
         r0TaISGQljq0hHTuJv/Z0kf9ayFx2R7ZA+iMvtOYMuESeW4MBoHvWg1DJLlLEClNrPun
         mH+sklWc4dUOO00WezAvRWggVw87pv2sx6g8dNAqHo3wqxaW0z5KXwfA6R5rH6izPYbK
         CMivGJ0WMYgQModqpmlS5yq+24WdbMjWgGc+Z8LQGhZm9LEwJGwDDNLnWmEG/XRDFTAy
         88JQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798875999; x=1799480799; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1cAsBYwhGnkY8mweEZcnyCOUMMQY6/RJRgUHXu7pAXE=;
        b=GXIwPpTg5hKz0wqPxVgRc9MPZ7ysOi6L8AVA3LbtbtfzBB87A+r3TC0rEY0ErcJDP6
         refepsizRafafcjNI6QWRmGaJlMfSWZhEdNZj3Gn/BYC1v44cW2zDL859WAcK8BFtI4Q
         RID2mwcZOmp2beuygwyEHzRHaviVRMVeyVF3ZhED0JGdH6ZLf/Fkn5R2ywQ/UYgkP4f+
         xlgLIpv+8v6E4eGJVzhr6VmF/BHpqX7lNqiTJdF9V8BIbL3XDmeXrZ92NowVW+RunUBB
         ESfYfsJg4R5vgDjjeytnXYJ3yAN/B8JCW8ti+N1AtEOQDTJA8/jc3e/I1/HYmc5PC/0J
         8UYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875999; x=1799480799;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1cAsBYwhGnkY8mweEZcnyCOUMMQY6/RJRgUHXu7pAXE=;
        b=HOpnW4sCVzTMS6C15leDL1UuPlco+27ZLddJiK7HsLXpAT1GhrJtRX7ZemRe9naXF4
         KLgJpLTbF+4j2+wGQgQaoJYRc2uqGz17X7KnGMsC0ABTugAsr7x4Zw1jDD7l0JLPa7JH
         Dvf4x42CYe2TEhdVG7x0cVpUzTF8/YTZkiCpwI4KdxtJMVlwo1jdOvbwtcI3cNl42bBc
         jEcOn7m1+VXOR2j6XuiNT2JviyIosy8VP2iVAELyPjIfaao8A48hLXMuOfa0FMrOtzm4
         JXxmlfrM3uieWtAkpXUyGeMAGDMeojngeSovA7QUf/GwdOVTTSA4g3x0uDltsPaEUOzH
         rNLQ==
X-Forwarded-Encrypted: i=1; AL+hErGbt5j6U7+EMYx6s4RA5xS8pEsghOuLShtHF/HzoRW7bYL1i9VCd1u1L93fKjLvekXkDZSsbLnysA==@kvack.org
X-Gm-Message-State: AB4q+uEgHDOI6jiZ+nXaIQzsy2yIhbq/K94sMavcu35zHSQN6Gm2GVqK
	GiEQq6CN2iexAPvlC8egQeuEkiuHsi78eoOwGn4QATu0eN3hMaK4TBiXG+d+qcrtRIuQVAQZp7r
	NhPiat97h1nuq1OeWk3QmnVNZlDD/diM=
X-Gm-Gg: AZFdTZdKC1RVxpB+rnpyOLDizBsnxxYScJqKN1OWxnAYVzfN6+myKycWQYi45y57j+F
	l3RNyD8110fbj0H1KlPoXHR6UQZ41f8s9aT0yTq9gO/Bt81L9DZaVXIpNdsANbuOV/7Zq42qmMm
	zs+4ABqqxJ86IPzJwORSJEQ/qazC3X3eHN2luxi/g8M6DYbbWueRloNyXeBb1BBEpjZLqbK6x+U
	diGBatZP408n+WuLxZ9nCQCNkY3T2E22DcNyOpr54dJOf9vPVx0zCwnXxVAETaxwi1WgOpkb7gp
	XO047nIwWf+vxcaLqwJsoTczmndlkfJ9dQKEVIQU83vvdhvW+/4fkmPgapTX2jTDyB6KHW+K030
	V97XML/8/MgaUOtyYUqJXuEM5Nh0zvNnETcZBjg03tlN/tFLTFYbEu744K+YMzoIDPl6jNOeiYX
	uw9j3ZiGycNPLUUPLgFQVYdX9PTxShmaohBhC451SPyUqkkeMOaM5Fhm8uF6G9n9GklZ8+qKfFM
	Qw/dzRZ+1kxUF8VFq26gssIL0gdmlJMKQrmP9G9gapMJ/kmaSroaPFWaYhF1ewzOk/NjIwQ+tVw
	Z0OP+QN5IcWcHRwElbWkWQe2OVAKHfnAJTivp8ENY0DPIvWDWzB13zh6g/iu81k5
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id
 4fb4d7f45d1cf-6d30e9bfb5cmr15346910a12.40.1798875998468; Fri, 01 Jan 2027
 23:46:38 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 23:46:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Date: Fri, 1 Jan 2027 23:46:38 -0800
X-Gm-Features: Aa3M54pkwktsZJQRV9nQMY_82XQhPWUGr6nLdhw-JIHbzVMxRahBGu5x0dlTMM4
Message-ID: <CAPRA58bQdkgtWRa21Rk4pK6zLDb=uETt23HQBCuuhWi9XHNSzg@mail.gmail.com>
Subject: [PATCH] tools/mm/page_owner_sort: avoid reading before the record in get_allocator()
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
	ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, 
	caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="000000000000e24175066411745d"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2F8EB100003
X-Stat-Signature: ra3wz8xawpr9kkhkofmnb3ua89hakbpn
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798876000-737319
X-HE-Meta: U2FsdGVkX187zjPtkFHNwvUkjMNN8YlyqBdt8BqDzyTvmTp0wcaCMWiCg7LyewVrLqDdTIQO4UePu/8ICKbSAOcYLiCj9HoECvDM+J/k3ziQWB7Ix4535dj7qhJ2ZJMUQwdoxy1GDzn1ULjSa3ab9ovhFEGxPhyAzZsUYqE2VH9PMEGNgeeBqD2r/4pes1BtFfbVp5aPARFQbn/F6WFyUdKgAkm9iIgS9Rf8O7OIDdNzqezbIFczPRdErc1iZ12AT9B33HOeN2hlhlJlhlqNZx+KFWRV+wpd1K3hVh9DiN7SBkpJ5Lnl52iK0vRinpKBEt1kaN2B89FALW0S0M+RfQYav8HksTrEGEKQewH8HgH0VnNxrUq8QXNEtTrYxaCfKrJGqp2REpMb0jj8eZS8dt03NRrZ68ET+OhEZqedWFK4bXtXkaSHawh7XIfhlQd7jZKvW3BfTYsAIbLi62adj6fAKpveIOh8DnWwqhaox1Ij4lawD+ywoeIKeNrclnjWybD3mDtDwk/Z0CtKFET0wUvRzjmHWQpB9zLMXUBw547iZA/Lk6YyFkFdkzBoGl4f/R7YvLO0vdY6JWbdnM+ngJotzX0+xhI0j5thZtF1jku3wvw2mXp2T/WHdidxOwH8G6CMSt8fBmiwxeSUd7Z8UEISfHKuEyiahPewmUjU/LWJQhRI5PYPCP7N5FtT4pzEfjADyz6B9xXND6n7uOCrTHoNorcdhUtRL/uIzwDrvmsNVdmd8MyjEUoPiDZbBZXxeeHOGg1oLT10M3xKyrdo5jqdmRH3QrwZzsEMI/mwIyNdadG7Jk6tAjuiskKoHyyf54WDApkuYjPtXLBOSRY1dvnFOAmV33QY/ag6rQmDRDUoPFo/1TipqR7XaminRZXy0wScxikBZkvKoUy5j//47eLDwEHK2ic09ChZRuOemEP0QkFl5FXZBU7xKza2FtEg0KzrhuKVWTojQn/hTTc
 pv85E95y
 mTxzLoOQ5JLzCvlNy3uBMQB2SATPmlXA8w8pvdayzF5JVvyQgS9UaBTozgg4OlPPIMTOEoU3MLdR6w2fZpUxNb5MJKqHsuaTQA6s4CBLjFCplo+RQCYDpqENiLSgDjMVyMD1ERsO6m1sROTfGOoTJb4lVLaNrOn0Evj3vXIyRkrbAL2yOhUAaO+Nup1DBd4qx8ahiAYAXgPkUBkeciVuUdUcCue22VrVAEJZXjzHebpJa0AdD0D4kCaNone9scAWpckgEVPIUM4QnrCLtzr8Wb3DpMgDEsEji2iomhS1xXOeCXZTtsrJeB/tSemIqLBHSeBjmH7/FtyiDqxH2SlIk+BQlvonoLjY2orBX+OE4RwO5VAQssbMSo8f+marlHiX2Rv0ksnDhODii4/3mFxqv1TRkO0iK55ZMoEnuLYqLDUZuC5EQxWbErLE6+wxOAv3pjZ3dGs7S8xjM8ZRDw+vCqxjokMVHlsGa3rYmPSfIeKQhnkFwxqKrHu3T+eRdO9VpPvUo3sdlMoGxNDQfKqVT02tsb4RQonRZKQRb+pP9iP2bRR5JqiklORHdggX0dTHSBnzxisyAgiN/tEZ+O+y2VPfp9FjWv0SbOuxZfVwLtTe05f5MfiKCn2O4xs9uG/aHx8mtoowl+Q6iEy3fvI0ONFNxMY0yHD/Mto73XTHW2YcGDLDF4gNhnNE3iXXJoGXeULjgvtg5nPs+fx4FGQkuXUtq/xyR7UZhOx2wgI4LoK+lBAumM0Qfdtzt+JZsPYCwyNCPy0jAvgqgNUcazoTsnMmrEAwngXBIZW9YKKE6N01IdaVOJisPo7yoK//9ZoWM2hClbfVnWUVf/YxRrOQg3G5xSZ7XlIiR+dIeoI2FXNnU/4rFQBPCDY9QrQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000e24175066411745d
Content-Type: text/plain; charset="UTF-8"

get_allocator() decides whether a record came from vmalloc by walking
backwards from "__vmalloc_node_range" to the start of the previous
stack line. Both backward scans stop only when they see a newline, and
they do not stop at the beginning of the record.

If "__vmalloc_node_range" is on the first or second line of the record,
the scan walks before buf. AddressSanitizer reports:

ERROR: AddressSanitizer: heap-buffer-overflow
READ of size 1
#0 in get_allocator tools/mm/page_owner_sort.c:501
#1 in add_list tools/mm/page_owner_sort.c:608

located 1 bytes before 131072-byte region

Stop both scans at buf. If there is no earlier newline, treat the
start of the record as the start of the previous line. Records that
have a preceding line keep the previous labelling.

Fixes: f09654bb8812 ("tools/vm/page_owner_sort.c: provide allocator
labelling and update --cull and --sort options")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
tools/mm/page_owner_sort.c | 12 ++++++++----
1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 81ec8192c..a277c930e 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -498,12 +498,16 @@ static int get_allocator(const char *buf, const char
*migrate_info)
tmp = strstr(buf, "__vmalloc_node_range");
if (tmp) {
second_line = tmp;
- while (*tmp != '\n')
+ while (tmp > buf && *tmp != '\n')
tmp--;
- tmp--;
- while (*tmp != '\n')
+ if (tmp > buf) {
tmp--;
- first_line = ++tmp;
+ while (tmp > buf && *tmp != '\n')
+ tmp--;
+ if (*tmp == '\n')
+ tmp++;
+ }
+ first_line = tmp;
tmp = strstr(tmp, "alloc_pages");
if (tmp && first_line <= tmp && tmp < second_line)
allocator |= ALLOCATOR_VMALLOC;
-- 
2.47.3

--000000000000e24175066411745d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">get_allocator() decides whether a record came from vmallo=
c by walking<br>backwards from &quot;__vmalloc_node_range&quot; to the star=
t of the previous<br>stack line.  Both backward scans stop only when they s=
ee a newline, and<br>they do not stop at the beginning of the record.<br><b=
r>If &quot;__vmalloc_node_range&quot; is on the first or second line of the=
 record,<br>the scan walks before buf.  AddressSanitizer reports:<br><br>  =
ERROR: AddressSanitizer: heap-buffer-overflow<br>  READ of size 1<br>      =
#0 in get_allocator tools/mm/page_owner_sort.c:501<br>      #1 in add_list =
tools/mm/page_owner_sort.c:608<br><br>  located 1 bytes before 131072-byte =
region<br><br>Stop both scans at buf.  If there is no earlier newline, trea=
t the<br>start of the record as the start of the previous line.  Records th=
at<br>have a preceding line keep the previous labelling.<br><br>Fixes: f096=
54bb8812 (&quot;tools/vm/page_owner_sort.c: provide allocator labelling and=
 update --cull and --sort options&quot;)<br>Signed-off-by: Emir Faruk Topal=
 &lt;<a href=3D"mailto:topalemirfaruk1@gmail.com">topalemirfaruk1@gmail.com=
</a>&gt;<br>---<br> tools/mm/page_owner_sort.c | 12 ++++++++----<br> 1 file=
 changed, 8 insertions(+), 4 deletions(-)<br><br>diff --git a/tools/mm/page=
_owner_sort.c b/tools/mm/page_owner_sort.c<br>index 81ec8192c..a277c930e 10=
0644<br>--- a/tools/mm/page_owner_sort.c<br>+++ b/tools/mm/page_owner_sort.=
c<br>@@ -498,12 +498,16 @@ static int get_allocator(const char *buf, const =
char *migrate_info)<br> 	tmp =3D strstr(buf, &quot;__vmalloc_node_range&quo=
t;);<br> 	if (tmp) {<br> 		second_line =3D tmp;<br>-		while (*tmp !=3D &#39=
;\n&#39;)<br>+		while (tmp &gt; buf &amp;&amp; *tmp !=3D &#39;\n&#39;)<br> =
			tmp--;<br>-		tmp--;<br>-		while (*tmp !=3D &#39;\n&#39;)<br>+		if (tmp &=
gt; buf) {<br> 			tmp--;<br>-		first_line =3D ++tmp;<br>+			while (tmp &gt;=
 buf &amp;&amp; *tmp !=3D &#39;\n&#39;)<br>+				tmp--;<br>+			if (*tmp =3D=
=3D &#39;\n&#39;)<br>+				tmp++;<br>+		}<br>+		first_line =3D tmp;<br> 		tm=
p =3D strstr(tmp, &quot;alloc_pages&quot;);<br> 		if (tmp &amp;&amp; first_=
line &lt;=3D tmp &amp;&amp; tmp &lt; second_line)<br> 			allocator |=3D ALL=
OCATOR_VMALLOC;<br>-- <br>2.47.3<br><br></div>

--000000000000e24175066411745d--


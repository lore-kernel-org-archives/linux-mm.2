Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 171EB606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpVvpbHH
Received: by kanga.kvack.org (Postfix)
	id B1C636B05BA; Sat,  2 Jan 2027 02:46:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF3376B05BC; Sat,  2 Jan 2027 02:46:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9919F6B05BA; Sat,  2 Jan 2027 02:46:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 68AC96B05BA
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:46:44 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D23EA1C3D64
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:43 +0000 (UTC)
X-FDA: 85610753886.21.A6A959A
Received: from mail-ed2-f7.google.com (mail-ed2-f7.google.com [74.125.228.71])
	by imf08.hostedemail.com (Postfix) with ESMTP id EE7DB160005
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:41 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PpVvpbHH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 74.125.228.71 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798876002;
	b=p/YVBnmJ+UYJXrACBF/TCvd4aRmYpppSiWp57FfTViwftn53NLIzgA9HI2dz7lMlnLbn/F
	wckOcJgf9q8TjFzHiRuJQRXEUUrd3k3PUr79ZhuEVRKRS1YjR1ZMltfJagbSXpRdjGqLG0
	f5PX3NtxvkshU1vVBh20kgVARrLVnr0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798876002;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=PqWj6k3+vmboeqFD3KunoiBcYvMe8tH4VFL8mwN0F4M=;
	b=UJm68AYG2zoRZXxyKwsMbIHnK2CCq4OtRS6tPUcfCDID7uzKzEOup9W5ga52geVITNOZ2O
	wL9I/xU3+dyecEzn/uCQoBhvNCqUkYcmH8xhaHjvxJqQYJR4syFmkkhSAEvYzilF2EiYsS
	fW/bu+KYG4dtj9wjyJTyeI2+SEMlR+E=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PpVvpbHH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 74.125.228.71 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ed2-f7.google.com with SMTP id 4fb4d7f45d1cf-6e2d0e6f4e8so652732a12.0
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:46:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798876000; cv=none;
        d=google.com; s=arc-20260327;
        b=YMpKLeSo2CEw3mPxBuOBDT7h0UGUnhTuM6YpjTqLA5SyxYMoMpr89r4FxYoFL/CIPP
         qv4wT3RizT5WgeHhVUUOT1XJNK7eJdDN801JnzcMIJg1agg9VYRWFKXlUALAt7eyJaLK
         DhDxQuQX0+UDIv4qTgF3Gh5wtSQL3M/VHmTWMDUsTtP48SqpG31NzNOUd5eNHMNgStci
         Wt/FdLqWFncilBPtTHqIlzv1rh7GHitcV5XDJ4oPynRHEXbrWpaAYGCSnsTUD5jTbo2J
         ygaMzv4DtfqyibGNkCPvBS7zBaQHO+GGi2bg6MThHy+Ka1znoc2S301XVSw27jDXsyxn
         hJrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PqWj6k3+vmboeqFD3KunoiBcYvMe8tH4VFL8mwN0F4M=;
        fh=dV0CkyomV16oNwtQ49N3+FS19LiqumHBAimP/Wnywfg=;
        b=QoNBA7KWvV1ioQ76uowLD5uf0FJStQMkvaNeIQtqFYqsesJzCDUgXrDKONHTz5INsh
         /b9C1a+H7q5rh+0Amd5a+5DYPxAK7DgkgCGTZbWfVfp6UZ+XTKgu0O+Cs/GY5qzQ0+Ta
         AQwmTopzZiOdA+gTGhHAI7M5x4HP0sXfdzKRJeflAT4vdiTUmRnpIbn4WjUynCV3aIjq
         BoGDHEimh1j1QUdW6Eqn87EhiliB9opGAWrsO6A9eiSOqxK91H8POmF68l64DglDzKo/
         UAFBynC8XLOp9Bgmmn15kpkGwvFJXZdEHFik1HnaoYEmiaD329FUEV5po4mwCjxhhBWc
         Mjgw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798876000; x=1799480800; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqWj6k3+vmboeqFD3KunoiBcYvMe8tH4VFL8mwN0F4M=;
        b=PpVvpbHHnG7Q6k3CZoHavea84DrHD/ygphvtPmQNcMZPGwOMnFKnWquGjC+TQBFnCe
         Y6Xk6X6i2OwuIENQ7x7HGvKTWvlwrXbSrl5l4NEKg20P7AqBXuiw2hQZK71iirIi4ImZ
         3AklHui/YoOrG1/zyzkwMmKXN53CXEQVjYuHVhjXmC+FPyyh+8ucii9FTxm3LJrlz6UC
         rrgZRia2Z+AYudxpmmE0VTAW7WIjJK0AKMIM0XXU8BuCbRThsMDdGIfn7pks6fFoIRTz
         OvKWwWOW3PIk2hwjPDlJk6vgnCd455OQs2rfzeE+HSUIpPZLNwHz+xOpc4PH/Iu+By7q
         mCWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798876000; x=1799480800;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PqWj6k3+vmboeqFD3KunoiBcYvMe8tH4VFL8mwN0F4M=;
        b=q1V4KPyPTWYhimDNVG57C/jTDD6+Fdpfa4mt0l/823rxKunG2CODrxa4AzQTde5n76
         K/RDx1qUCoOKb/Firqe/yCexhR9hn3vN5cPhXyO5KmdBZt9zXkxxACsVon6gGKa9NP9J
         gO8hIuF0xUNPEk8czRsuodEo+AjoPm1Rs3UQXrbnYnBLZzSAQzRS7oUOBm1duamFQZNs
         pZjvZr4yhkhjDEAWLu9uhiJCTzKTSbrSiVEjig1pZFW/8uNA7QEahIhnXoDbu18aJukD
         gtWBGL5lDMF1rqB6Uo2qxPfRQ5uFXghi6SjllVSJbmvLt+9QzC7DShEMohN1NUn/OfGb
         eSdg==
X-Forwarded-Encrypted: i=1; AL+hErFO/I964+04dsFHUHZxi7aP+W0Cm4cXZTMifFs3lhR3miOcpp1pmG8nIc6ZylP8xnO62c+Gfj7XcA==@kvack.org
X-Gm-Message-State: AB4q+uEZ1Xx/hOYnUzBuw6o3/jqG64+qefq1iK8kytcXHE69sf8p2WzK
	KDWvWo2evPvNGRIUIgezKFpUOAblu0fPhPoa4uMNzR3nZYHQmgigmgd5DGPhgJIJkPqCRZ0YjoL
	Qy4x27Qe3l7nhiR+FKo+fvaN9Oofe8Eo=
X-Gm-Gg: AZFdTZch4tqWUhRqoalM4/mQRb7T4TKSQ13y7NhzKu7usrbzNbZc1RynVJAZMMEQd53
	wXIHmP6cOAbMoRdkIZMgur4+ZUROqBVW3PRXzIx6d+JStKDb7GXKwo6B14gCn0sgIcJJ7q9Y8yf
	uIEwbzq6VsZ08LXeqYPCoMavFrTNqY7eIMVOHM6z7AHNGSdTEiX+0gEQxWyx3d7pGTjhHSIIguy
	x+Hnk/bEML7qAc2paNcSZSa3ghHgVRVpT7Kombva10HatWkgdRUf67Pg5et8MD7+sPv4c1cGGCt
	7QXv6fcCsLbvu9lxpzUP0zU/y5cz6hbpJQvnt9Pexx2s+/swd62fL+q5Vk/IABHwRpidCh9QFtl
	fMhj049oBwnUiONqZV3B5OBepsQIWGojYnABobiW8FXBOhDDKHl6dwirwXAPHCj/Kz32iWkinIL
	1OwVggAG1BnM9T8rt1J57rdaxsbTAMrZqZY9KPMiXvnGbYlm7Zp50Z8bcY0ctE4xU48fDKNFmS2
	zPCnr6TXA30fRg9rvX2klk97bULbM4ULS+ouZw7AP3c3S+zxxWYRvDvnTyIYrRc3JVWsO4g5i+5
	QkF2Tgj6lrlC2dJV1kMU8HLa1nrIEdiOIzvkWMdKVa5GBz0h+G0MeabxTNGVIjV+
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6d30083c55amr15868925a12.40.1798876000081; Fri, 01 Jan 2027
 23:46:40 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 23:46:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Date: Fri, 1 Jan 2027 23:46:39 -0800
X-Gm-Features: Aa3M54rDkpqNeF3GgoXdolNkFvp4j7utxqZUQSBtb3U09seNObNhgz9tQfQ2kGg
Message-ID: <CAPRA58Yn+KJyjyS=76N8RzDGjvG-c2_6d1Gku1gQ7UbEsVn0Sg@mail.gmail.com>
Subject: [PATCH] tools/mm/page_owner_sort: reset the PFN line before reading
 each record
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
	ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, 
	caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="000000000000fae0100664117477"
X-Stat-Signature: 7k7d1ezdny59n7uduqn4acmrpyrjq5nc
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EE7DB160005
X-HE-Tag: 1798876001-734620
X-HE-Meta: U2FsdGVkX1+8S0j3LqHeD1fU2LeVUsIkK2SIf4svNxm2XbFbdevTQ3xkD5CR79dTtrvrNfhQRdW+F8NrP3VipLMNq63lRpc96zXGqwlFyy6s87zqnlPOh6I81bWfy8wYz5ZLGpn6o9ZaWofgvTSTKxBdw9+70MTQ5UNpQJ3ct30ftBZR21cM7w3DzqTkGO8KsYZC1pR/54c0IRYZdSHEo3rcpPAyzkOPmvOeiBYNBAKzQzNDzKQ4Wg43wUI9sBOaW20+9S+4qFJ3y1LWzGaXnTfgIgURqQJ3Iv/asE8Bn2Ieh8tjNZ8LeBAo7jv6GfII6/o9Wm8savIfmwrkOiHnf+Hzcm2df8KLKcgau18i8UJyD6rZYwTguQQ3xog2tDnDse5993ZgIzQSyiZcNxQ6CJkgFzUNrNeQABNYPTqACEBgpqmUbH/dGiCRqta7MA+vfBC1aVXnfsU7MqLhqeaEniyDefL8o5MRc7P79jSDr82StEgLjlxvP97Q+E+wh4cPlQKWpK5tLKME+a8syDMVd23Q58d9JdcLj4PSllUERHdnogrKz1nZlp0wLUze20VS4Q6tcxd9EyY9uCGhlIN+Q4OsGalXfim958kCybTnAQ5Li0BqXJKT5BCZgoOnLkFO9DeWkGpS27PvTmXGQXh6tFzp9OTIl8thdeDBFZnoMRhr7LKD08gRvFo5enxCtoSaBZ1Q+9FMVE9VQOw7P6CTvsdbKgzUNky50nw2/bKPSCWNFgjHyEtxiFQGIhvcn0e2vnr0s5DnvY6Afi5p7zGQ7oxrIiuTvlrMITXkPa/vW8c3nikgD3w1xRbdbbFxXwJrKdWNYH5mOp7jT6OcKnsnR5oonSSyiwCeF50FGYaUICYCxtOwRG5KiU3h3jfMp8ROY5kCXhU7ez+jRZz3XecMs2kfCCM0yxzvYo4uD//8/I9v0jrHYPLkYpPpl1wsU4A4woawB6IJj6i9HmG0q6X
 OOe51DXO
 Bghb3Ek1znEZmHjLhhq1ed5Du/NIbxeGr6PM4KJIIP7BTJb9H6k+AlxSpIweLrQRHUJes65CDP3ASVvO5shytSRzyW6WJHjJnsTvCWwPMEjSYK/If+bp9+ei4hpX9e/55xeWZE7SDqcIYbOOIYgGJqmHcQ8iVgOTxWtVbv1UhvbjZnOMwPi93xp95zQeW8LfwhCfSsF0SaGMvXwtjB1bpi/nLk4DYlUtzDmk+nig40VzAOpc7h6JPJNsrn363otcBGUAQpvQqhRHivkatxZvkKT5vss3H13AntcNRuw3CAyknHeyUlvpAm9rtGy56d7/LpWQKYBDjUKir1VkYyNp0Ct2j1KD64yUGePxBGjMpDzqiqOFYXonMZcjLExdmjOPYcV9eHCnnCyblMesSphLbG+Am/iVanKwpRv8+YcmeFMb5+Q1XsGd5TWHrsqG1U73Pvv0eMAiiDKUzPQC8otft9twKPDk/EqVwoSoXVf+cEcTMBIVToZYos6xi8hGLv2JOWX0k7LVhL34tTolS2AIuJB6SGvHwqoq6Gq3hnx4h1LAN3z6am5dtrx25NzIJnwXAXvUdNkG4Fv3wa6vJF/BWfbCRCtPVsDrKV5ru+j97rzXnvGh8UulOaQvpL6zOp6GxiQ8oo1AeqDjYorpbMKr6tFqpM/bn8EfyXYCYfMQPEPVPzRAyTvITtpuU1ZTEhQ0jifO4zWw6Vgt+zjjzlHY/Gs9LnnzXL+YBnt3EDvNGcn60tyYAtsRWEH5Z8PGJi8ZlAcIe82/PAFIfR0dK19fVVzn2+t6HqzJu04l1wGZoMTgnq7l6z2mq5OP4O0pgoiziKhGG+b0EtverIkBZHPAbtLoIbGIFbvnu3RZw4/cmJcueLLfNpAPUKsSkzg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000fae0100664117477
Content-Type: text/plain; charset="UTF-8"

read_block() copies a "PFN" line into ext_buf, and get_allocator() uses
that string to see whether the allocation came from CMA. ext_buf is
allocated with malloc() and is not cleared when a record has no "PFN"
line.

The first such record therefore passes uninitialized heap memory to
get_allocator(). A later record without a "PFN" line reuses the "PFN"
line of an earlier record, so it can be labelled with the wrong
allocator. For example, a record that follows a CMA record and has no
"PFN" line of its own is printed as "allocated by CMA" instead of
"allocated by OTHERS".

Clear ext_buf at the start of read_block(), so a record without a "PFN"
line is classified from an empty string.

Fixes: f09654bb8812 ("tools/vm/page_owner_sort.c: provide allocator
labelling and update --cull and --sort options")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
tools/mm/page_owner_sort.c | 2 ++
1 file changed, 2 insertions(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index a277c930e..13aea2ccd 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -123,6 +123,8 @@ int read_block(char *buf, char *ext_buf, int buf_size,
FILE *fin)
{
char *curr = buf, *const buf_end = buf + buf_size;

+ ext_buf[0] = '\0';
+
while (buf_end - curr > 1 && fgets(curr, buf_end - curr, fin)) {
if (*curr == '\n') { /* empty line */
return curr - buf;
-- 
2.47.3

--000000000000fae0100664117477
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">read_block() copies a &quot;PFN&quot; line into ext_buf, =
and get_allocator() uses<br>that string to see whether the allocation came =
from CMA.  ext_buf is<br>allocated with malloc() and is not cleared when a =
record has no &quot;PFN&quot;<br>line.<br><br>The first such record therefo=
re passes uninitialized heap memory to<br>get_allocator().  A later record =
without a &quot;PFN&quot; line reuses the &quot;PFN&quot;<br>line of an ear=
lier record, so it can be labelled with the wrong<br>allocator.  For exampl=
e, a record that follows a CMA record and has no<br>&quot;PFN&quot; line of=
 its own is printed as &quot;allocated by CMA&quot; instead of<br>&quot;all=
ocated by OTHERS&quot;.<br><br>Clear ext_buf at the start of read_block(), =
so a record without a &quot;PFN&quot;<br>line is classified from an empty s=
tring.<br><br>Fixes: f09654bb8812 (&quot;tools/vm/page_owner_sort.c: provid=
e allocator labelling and update --cull and --sort options&quot;)<br>Signed=
-off-by: Emir Faruk Topal &lt;<a href=3D"mailto:topalemirfaruk1@gmail.com">=
topalemirfaruk1@gmail.com</a>&gt;<br>---<br> tools/mm/page_owner_sort.c | 2=
 ++<br> 1 file changed, 2 insertions(+)<br><br>diff --git a/tools/mm/page_o=
wner_sort.c b/tools/mm/page_owner_sort.c<br>index a277c930e..13aea2ccd 1006=
44<br>--- a/tools/mm/page_owner_sort.c<br>+++ b/tools/mm/page_owner_sort.c<=
br>@@ -123,6 +123,8 @@ int read_block(char *buf, char *ext_buf, int buf_siz=
e, FILE *fin)<br> {<br> 	char *curr =3D buf, *const buf_end =3D buf + buf_s=
ize;<br> <br>+	ext_buf[0] =3D &#39;\0&#39;;<br>+<br> 	while (buf_end - curr=
 &gt; 1 &amp;&amp; fgets(curr, buf_end - curr, fin)) {<br> 		if (*curr =3D=
=3D &#39;\n&#39;) { /* empty line */<br> 			return curr - buf;<br>-- <br>2.=
47.3<br><br></div>

--000000000000fae0100664117477--


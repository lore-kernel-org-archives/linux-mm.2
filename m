Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05B90606A683
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuuiHK6Q
Received: by kanga.kvack.org (Postfix)
	id 130DC6B05B8; Sat,  2 Jan 2027 02:46:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E18F6B05B9; Sat,  2 Jan 2027 02:46:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EECE16B05BB; Sat,  2 Jan 2027 02:46:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BAD276B05B8
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:46:42 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 348101603E2
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:42 +0000 (UTC)
X-FDA: 85610753844.12.5D99ABF
Received: from mail-ed2-f4.google.com (mail-ed2-f4.google.com [74.125.228.68])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5358A18000E
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:46:39 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PuuiHK6Q;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 74.125.228.68 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798875999;
	b=pj0aUmmDPL1iH4UM+sidjZTYJ4jN8ecGT3uPufh0YbMN4Ti42IO4eaKaEHDx/cGV6/oQ5y
	wLI+RA6x1Bqd94clffRMqP9GJrlfMWUX/bQOW1uNUMbH7+aGz2G0hKdpQfBdhUvA5xuQkU
	3o+AtsMmTDsIu8ISNhYQJd+TRh7c2cw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798875999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=4XRwiZ5lvHlumrWh+bEjs7BdQd/o+EvyC4BbmDt46Nw=;
	b=eBieeL2ISlPhxuscgEVgulSQbSNJxVmG0qQulgmHB6w6RR1wNJOFnb3Y8xbenSYT8zdwNZ
	lLErK/rUXCIwvSECryKISi81CvZal/ah3C6I3+G3GSZtN7Ny1p3xpX3Xj4C6jDoqR7FFDJ
	xEf9iYdgN2dBVGIRJpfBSlVX//UhFt8=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PuuiHK6Q;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of topalemirfaruk1@gmail.com designates 74.125.228.68 as permitted sender) smtp.mailfrom=topalemirfaruk1@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ed2-f4.google.com with SMTP id 4fb4d7f45d1cf-6c957d988b1so5211643a12.0
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:46:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798875998; cv=none;
        d=google.com; s=arc-20260327;
        b=h0fcwAocszU0H9NVkkz5ESIHYPR1oP2v9Oos7LJVxmmhjDgSeJ/QkKTNFtqtH7PsVP
         g2Na/2cJhmpKpSdR2LNaLkGWFtltfi4Vzf+Z+iwGLOTvlM1CTy7gg+iaaTEjOoe0e6bK
         MgVC74JMSNlNyafmyNznFqRd+Dxi6ORF8FpOwaOP4MmivqXeI5AbBwjdawbfAnF1Zs04
         kA6rRNH2UAdwBhN7flAZcT67VYC79NUiqJdNTZxAI1KxR0JTdL0iMnhYsA5LGp81+xVG
         IWpbuqT5YMsS1Q0v0rbV0KSE3ia/mIMDT4fz3lD5BvxPsJ07qrZBq1dDCRV2GPziQCC5
         NNwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4XRwiZ5lvHlumrWh+bEjs7BdQd/o+EvyC4BbmDt46Nw=;
        fh=zsmzr6D0tjKTK7scJdCiaMFgFkZJanv2Jimk5cPmlCQ=;
        b=ZNdZqJW1iQm5QH0wZUlgvBuL1WmqlF/BODVH5KvNa/+lV8JOsHcY9kZeXWkdZBN5+J
         yj3TD8VkBkjNTgBJeWIOAlcVg79BPrM/uUJLk2j8foIXrHjb1jbsOo2j6THnF5XCLbCo
         iTZucQ/JJ3/SAlVUafAqkOjG4fi31iX8UrEGilbS0M73Tx0bcDSBRfFGzNHB2d17njct
         Iqcg4g564MvcuKcq+ELoL5PQERQv/RamWIHnre4QWMTWMrbs6vxeM0Fqc2KKSNJGGlmt
         /m77BPagn9ozZdiYk7dsSH3CpbPeTorIJrSzAI+AAspNc3z9h7JyedVgKiciJMUfdmx5
         MlCg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798875998; x=1799480798; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XRwiZ5lvHlumrWh+bEjs7BdQd/o+EvyC4BbmDt46Nw=;
        b=PuuiHK6QBR2Iaq1rlgXWoxnyCQBwwFMNqIVxsriLiudZEBtrQEdUMdzSeksPT+qBKd
         /HWs75+vRiDmeEA61MkSVl1t7rp5hAvUv9BedmQEojBj4nd6ZWV43nFB97A5h6KhqWm0
         WlBu3ooQ2Vd5JmFB1tjiOceJlkPQhVrV9P/xvEzYtfVkl6L9p564WwcpU3jEMLMhzyFK
         YrjXpxivupuu8/IoTbePtHAu+BezHdcSoI4B2M7YxPTvMWkFMhneD1kFHqf6vsn9vW25
         wRJGxck9nPfpemXtJMW18Q49Z2VNgtnbudC17+Obb6zw33rfcyzewO9V/hQ6gkvn8nHe
         qNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875998; x=1799480798;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4XRwiZ5lvHlumrWh+bEjs7BdQd/o+EvyC4BbmDt46Nw=;
        b=2CPUh8W21hvj+I2r+WDQ1LA6Z+K3fD/tRCtiR3apafUbnIJiUFWPPB7jbRloHRSDa2
         ostlSdMj7ubt2A172YLoXxIAQNcbGtBVyDsSrrstMtYatUwwsXoreedaEOfsLB7EKNl/
         1g4t4rilpZdr9nhgfKC3JMqMPTMEhh72HZQANkZAJIMJxDOgDvFwt7RaREkFNS73cI3T
         /CM0rOf/koYQXv3wIii1TGmoTLU1zccu4UlVkTgdC/sH9AWkB4XXFgErs56e46/+TW0L
         MxLyHJRM+AL5xJDjdgO48JDFhXiMULkTVoSpfSB0OlrBxqrGE69ijaaunDxGx2ON+mgy
         wrUQ==
X-Forwarded-Encrypted: i=1; AL+hErFVHoHiE5K7o7ZCV2W3mz/ovIFwHcW1ZOmNf9mD9imRNFGoWClECwHzJbqgUJMsjQf2QWn1rmkSlA==@kvack.org
X-Gm-Message-State: AB4q+uH8QMmayTmfDMnKAma0FhALN4iRYxvx1Zin/9SGDNe9qSWiiwDw
	ZG28QD5nWz0WcPP9MNtiaVwTiBA8bIiniJt9TNvf15jBwGDU56ZTzVpvkSzDVb+rytB7fmzkXcr
	FAty6vkiF5p1Z1EPkSupEI96M0nRL/pElNn9yzSE=
X-Gm-Gg: AZFdTZdcDkTGWz9X/kGN5Q9aAxsoP56kj6InAWqPluuGlerayDnnACihOi+4R0RhmTG
	3uKtKh3PesEz7PdU2V4lcgXD+43JZkrjI1FHiSk+BjVMVwTyRlcjg9/Paa7+IXABrf9oSVA+drL
	FPjduDfCI+z+cCSZJOH50SSikYg1+y961WlLWHAZNYuQPPJ3T3tPnHEIB/YDPbhK8TgaGzExp/E
	BYS5pqViv+UwPxBfqIroPLFsjw0aSe9FQuR00jn6IsXnFNQ/6bla9RGuLJ0L0VvdNStKvCQ/rTM
	5VoYhSQUprrGTEILNkGex1+HqFD6h2fRCcAns4blpSoC72VNE2+7H47cQkzgp2BY+FRUBccLPH2
	pGYfRKzTxYdYRg6+/QwMygZnKnlXQQhPQZWey6UPmX3MV51GEH3rtk6ZJrfixb19tYaZOslqyeh
	ocCQasUs+5u8ZaDaXnaczKuiDMlc4U5Owc31+eqLQR4cORV/31wfCap/q+ic07eWBVQ8Twd8W4S
	ki9cY2FpugWon9PISCQ/V/rl6+vpcxGLpfMZRHKXkebhjTBuZEbfjWAYpL2zavxqXv7r8KQebqG
	CE5QcBnhsKCu2X0xcvkIOfvHSkgTsGPER/Bc8w7oG/mJaPxrjJJ154NQMT0V194ykQ==
X-Received: by 2002:a05:6402:42ca:b0:6e4:3e6f:c22c with SMTP id
 4fb4d7f45d1cf-6e43e6fc35fmr1543022a12.12.1798875997886; Fri, 01 Jan 2027
 23:46:37 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 2 Jan 2027 02:46:36 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Date: Sat, 2 Jan 2027 02:46:36 -0500
X-Gm-Features: Aa3M54q5qdgXmQze7Te0clFS78LGvxhpqKZRx1n39IypsP-7bNGJGaqSCvfOnCA
Message-ID: <CAPRA58Y0CYcwC-CuSrfzYCcG-kZi5itFqX0HC2dhKXod567hLg@mail.gmail.com>
Subject: [PATCH] tools/mm/page_owner_sort: use memmove() to strip the timestamp
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
	ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
	audra@redhat.com, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="000000000000d95b9a06641174c0"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: q9r1d3433x9txr5xtutw8ypg5kz8jb3y
X-Rspamd-Queue-Id: 5358A18000E
X-HE-Tag: 1798875999-564892
X-HE-Meta: U2FsdGVkX1/38qDgg04qoqBKmFzWD2SvVXQpKrr5ICtGklGD7af0l1GAuQtqjAweuUk/2vpvLxOyWEfq5dxAPjJbVOn8KmYTb0UBjI7Q7lp7UtW+t86Xc8SXnNYUR2OB8zxmdsMWfoaLWiSJOzsWh3WzCk5/76CKf85vMHfV7ZFnzHLixA6AUlPUePwsGjFUePjeHVDVS8riSYZ+qlM47kW7R2qjXNxDlwG13D9yXNBwG0SNxUkQHrXZj9SmelLxWjtAIWJMCbJ0QhB44x/NSEZkssXgcXr9Ct50ZceBWxAWUEKLz8W71lB+DZx/3BIJWx3eWrFSxZ5SEW6hkZYxRfn0ki5oV30k/pox7tMjIdSYX2JqvMvvJtCXsylpMJtbISB0QKhoAAPm9F43Vs+/uhiQWaIFM3MyuVklVAJy/ywxMAcQobjgZNxJxZ0Mid6vLK4CJdceygjVrxt6W7efrrT8FNBzOLh5nFcc0QZwgiPubfzsxiIq/RytfStz3DOGZf0KavSMqDooMwj4iVjJvAa9mr/u0wzzaSvRWdK56D0p3MrH8AVr/0+kRV9etzBiqjK14UsQQJBF6DNeSyaLS+iM3mbcCM1Ooj2Vd1qKOD3KKe3FH9yWFwCcWcpXxlChDacHYnyBexs8h09LTFzAD6mr5eB0PLvg0qzyks058q/gF+gVjVLXwhj7dJIPUpo/qmwuPF3ZzuY/oXApl8xQidkNM4VK2YrGastt6CxWmwgmaDYdO/Udtw18S5raDdb9EMZcAgoVRuRalkIJ3QBt6Qp27gjB54ewtnCebehVe2653lU/wgcWL3mrCf45P4wolk/pghFSSr9rpDj8kPGET8NEAWJLm5/8m6Iszuh/Bgh3FDTqBo6zj6d7QMufQQInrtboejnLPsY12rMgLOOs2wGok4AL+LPNUTlYYjQ4cwnJI53MYivuLl931UZEIX9M8ZdPoOEelaT7sXPmlvC
 5CEvtC2b
 mIw1C6QuBBwX9M4r3e8ZaRsk1lSsKSXDEKeEqEUl+98tiMQwq5G6KO3MZvSK03rRjtP86PhUQWltqnIe5TQg4Nt/d2aUfnDLISYyxJ07TtrR2INuoWdfCuNK0pmsOSNkbkOzvCMCiPG7MmuzMpGtRYMPiu7R37iktJuTYSTv44qQgEzzZlBRYU9Th0CiM3ZIw0DpLDcR+WLnVbUZ/bp0rGmqieEVFDTOE6H084BzhC0zejCv8D3fZJIwMVgzbLtogR1B8YYlnZd8rc4yveMujYM9vGrg64RATo88P6rmQgSn5298F47mlgePPYGIiDX9d9xgvprCWiNXuX+mz2WWM02u/OsQCmRnXvczW6Me0h1px3b8VXyLgNf/yHumodfhaGUi/rmOW7nyDWI+3THW5hvxykpweHsDs/ZNgRuf1c+AWnWS+g0BF6wIpCW6wKXZ0P98QTSUNh0ofjAYmatVvsENUzxqjaq12bSzYvDTzoyJPd6sKoJ/SC2pQbe60VDZ48M3JgCZFCpgUwnuDfTdG7F6/WZZ0/5gBXb9AP4EwRoJn6Xwp3HrOxH4JNLycEzlw1LRPS3FvxePiWmc4jmHDzhMdeNW1UpPlv/D7jq572JDXwa0jzbbATcosOGJcYI8R8MkoC6JYvDavbiWr9iUBU12/w7P5WxNjI8tsZbtNoEcv63lrR8VYvNXlEGGKehWANcIg3Qx5SJGPVhVWDoFozyrFZFMjolKmczCH1yay0+6PgBq/M66qMyE+DsmWz6Fz6LwGR3Las6Bc8GMEghLWi7HoME0ESUnCwJHN1roVxPk7ojAL0IcfCg76gtQAJkIN/+qEw4YilrOzy0xsXu9Pf+FCjwmYBX9gA+snjRlSDmb5dZConJIsuZ3J1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d95b9a06641174c0
Content-Type: text/plain; charset="UTF-8"

remove_pattern() deletes the matched timestamp by copying the rest of
the record over it. The source and destination overlap, so memcpy() is
undefined for this operation.

The overlap is hidden until the record is NUL-terminated before
remove_pattern() is called. Once that is fixed, AddressSanitizer
reports it on ordinary input:

ERROR: AddressSanitizer: memcpy-param-overlap: memory ranges
[0x...19ab,0x...1a2d) and [0x...19b4, 0x...1a36) overlap
#0 in memcpy
#1 in remove_pattern tools/mm/page_owner_sort.c:255
#2 in add_list tools/mm/page_owner_sort.c:598

Use memmove(), which is defined for overlapping regions.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct
collation")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
tools/mm/page_owner_sort.c | 2 +-
1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index ff64315d0..81ec8192c 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -252,7 +252,7 @@ static int remove_pattern(regex_t *pattern, char *buf,
int len)
if (err != 0 || pmatch[1].rm_so == -1)
return len;

- memcpy(buf + pmatch[1].rm_so,
+ memmove(buf + pmatch[1].rm_so,
buf + pmatch[1].rm_eo, len - pmatch[1].rm_eo);

return len - (pmatch[1].rm_eo - pmatch[1].rm_so);
-- 
2.47.3

--000000000000d95b9a06641174c0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">remove_pattern() deletes the matched timestamp by copying=
 the rest of<br>the record over it.  The source and destination overlap, so=
 memcpy() is<br>undefined for this operation.<br><br>The overlap is hidden =
until the record is NUL-terminated before<br>remove_pattern() is called.  O=
nce that is fixed, AddressSanitizer<br>reports it on ordinary input:<br><br=
>  ERROR: AddressSanitizer: memcpy-param-overlap: memory ranges<br>  [0x...=
19ab,0x...1a2d) and [0x...19b4, 0x...1a36) overlap<br>      #0 in memcpy<br=
>      #1 in remove_pattern tools/mm/page_owner_sort.c:255<br>      #2 in a=
dd_list tools/mm/page_owner_sort.c:598<br><br>Use memmove(), which is defin=
ed for overlapping regions.<br><br>Fixes: 63a150623a2b (&quot;tools/mm: fil=
ter out timestamps for correct collation&quot;)<br>Signed-off-by: Emir Faru=
k Topal &lt;<a href=3D"mailto:topalemirfaruk1@gmail.com">topalemirfaruk1@gm=
ail.com</a>&gt;<br>---<br> tools/mm/page_owner_sort.c | 2 +-<br> 1 file cha=
nged, 1 insertion(+), 1 deletion(-)<br><br>diff --git a/tools/mm/page_owner=
_sort.c b/tools/mm/page_owner_sort.c<br>index ff64315d0..81ec8192c 100644<b=
r>--- a/tools/mm/page_owner_sort.c<br>+++ b/tools/mm/page_owner_sort.c<br>@=
@ -252,7 +252,7 @@ static int remove_pattern(regex_t *pattern, char *buf, i=
nt len)<br> 	if (err !=3D 0 || pmatch[1].rm_so =3D=3D -1)<br> 		return len;=
<br> <br>-	memcpy(buf + pmatch[1].rm_so,<br>+	memmove(buf + pmatch[1].rm_so=
,<br> 		buf + pmatch[1].rm_eo, len - pmatch[1].rm_eo);<br> <br> 	return len=
 - (pmatch[1].rm_eo - pmatch[1].rm_so);<br>-- <br>2.47.3<br><br></div>

--000000000000d95b9a06641174c0--


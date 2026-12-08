Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD9A1606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=fFRM6rm8
Received: by kanga.kvack.org (Postfix)
	id AC0516B05B3; Tue,  8 Dec 2026 18:11:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A97846B05B4; Tue,  8 Dec 2026 18:11:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AD0F6B05B5; Tue,  8 Dec 2026 18:11:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D6F76B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:11:35 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C8ADB8017B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:11:34 +0000 (UTC)
X-FDA: 85522364508.27.97FCD0E
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf21.hostedemail.com (Postfix) with ESMTP id CF1BF1C0013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:11:32 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=fFRM6rm8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf21.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.167.52 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796771493;
	b=ny1ALHsAnX85DbnV4GbFT1nm5yEYPR/Ce66WOEkh/L6tUYVrJc/Dt7Qs4mouWGOoLwOoVC
	Whm46v1EAGaDNzlrgef7N7FJb9z+MfKfd9N3CkvHVRpHt0LljynksYf9LK6vRGiuEVq+lA
	5lWjMMx75ehPYDNCgMOudTg38E3taEA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796771493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=daQy3jVwlYyhPamUj91JFg08fO/ddPYF3Iy3Og+yJLQ=;
	b=6hQsuBbNA7N05V8YZUAamDj4cLunQZMRAgaBcX/m3QLxlZq1l03TBxpzgoZuqEJVqHRd9l
	AvKm9csfHWChQX++enE1gnWHY7SCYFppgxHITbUi2GI3uiWwNCr7TkJ0IwlDG2UYGwLupW
	Gm6B1n0WWRXUFK+PTSL/1L86kTQXhvA=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=fFRM6rm8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf21.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.167.52 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso205978e87.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:11:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771491; cv=none;
        d=google.com; s=arc-20260327;
        b=Pw4aD3z/+z450WvW9ZdvMrztFQrp8VCYO8UcukZH2EqeJvkK3TSdOCkSxnn6RHh8w7
         TEj6VpI38oP+SWFY9m3DLgF4xUWcMZrFEKlfoTQok9VwbGbZA94J8GvR5Nun6OCIsgev
         JZd3AfFiMOtjlS8+vLU/bAMUIG8dz38sIZz3eVZIxxbgzSBGyXfbXK59dDRot0W+bkYT
         YHytNpSgHjQqEdv0PdukD9tk7NU4iQX5yUIl0r0WAre35eO49Ds1lQWZ0X7AgyD7ytpT
         MnqPfFfPSzNfUp5WC1iAd/kHkR7e/VTrAMNN3Dkn/m90iHYPo8j7D6Myl5sJqsDC9pZV
         cZOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=daQy3jVwlYyhPamUj91JFg08fO/ddPYF3Iy3Og+yJLQ=;
        fh=evhAOEScNWBByOTMK0B9VyhAb3xTWsmAIkid0g6nf2A=;
        b=donjytVkAVbaeGVeaAs4okQzYJNdXptvcXpt7p6GtyULQt+ZfeKP6+NgmwehTs2XyL
         gD3dmSXeoXxLnCQibCWN4c+9FQedNRpyeo6kwH4w0hzZCRC+3C1xi96HHY3/X5uc6EgD
         HEQx0AOdlIi27uZ9fJqzZp2i2oPrBKS5k7lFeWQdFspMoRkTPj1+KI97z849q/q/hZl4
         IWomIWRBRmBxqZLaU9EGxAMzu5HRGU97wzEKFvm/RnAF/UdnSQN5nOheLm3aJYtv2vzU
         z1OBep1qLhxEQjXU63DNpJSvs2xpa+JwGWhAweFkexZ0r17XahBQ5dFq4bvD1gY8nBm9
         Igzw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796771491; x=1797376291; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=daQy3jVwlYyhPamUj91JFg08fO/ddPYF3Iy3Og+yJLQ=;
        b=fFRM6rm83cfO4nb1lcPLb2yZnnzuO6iNiIq4GgusDLnKS6sCIp0N1HqqlVcVtjpBTV
         M9xnUlBh05vFkQtHBiCp7b9j+koBIsSKtpTlAf/66yxgmSruO6/seHVt1Xzzby8oVzYE
         c7LnZNUIfw7UfYyeyjW8CCAD2+KMXKKhIGLBrz+Y4Qwjpb/TzeWgAH5ya7mSdjzWcwaL
         o4chi2KrhXxhmJxvEYPOoiZcLayg1YGPmM4rokTw48vwXS6qk7r0CaGzWDrqcYYy4pBJ
         DVfezgOpVxnbIxDtATpnVjRztFrdnXuHCwAmMJecLR8En7TwIkPZQKIaFPjG7/YhVE/V
         xu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771491; x=1797376291;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=daQy3jVwlYyhPamUj91JFg08fO/ddPYF3Iy3Og+yJLQ=;
        b=CFLF4JQNyj0ZGPGJ/wQwzJVEJ/CMv7PIlMippA30BaS3dCad8xjt1/tZekRqOfffdg
         +PLUzAWSNQ45y3P4dDHYJ3WGa2j57CJFVMMRUkOQZOym0DruB7ZhgDrojHIAp3N0UJCl
         KJcuSFLlcsyOnQ5Ef+q9GPb/QWR8pCM98WXM0HCgy0gFXk7Xb1raMhfbwun+OYJTn+r5
         UetMvCqMQuArlud+bAr2rbGtLicfdlVhLbVdQIX+nWaqpW+v2PFbESV7tgk8++NTsJFo
         IYvAHNm2f7EoatLXFbxvZfeIb9vUVW0wwR5BQHZHjTIz3F8L2tdsLaRlka9pb1MNeoZB
         nCtQ==
X-Gm-Message-State: AB4q+uEi0U+4cUZ2jPW/oqAma8+jmd0caA/WuTCqDHRVH2bZttfslc1M
	iH2/AASrMjU3e1y7IXIl0/YrzTxpKIrzgHJugvditkD8nQPr2JgnTPhsrE9uAAp1HcKe6Xq91vt
	9rDpikqiRy3FdxAfUI7INOXPJpH5HOOB/Hm9L0kFP5yvAR40C+CrylFVjMg==
X-Gm-Gg: AZFdTZdGG3sSVqKnSZwzivFss75EJVYSAqtKxKszWlciSICd4thZgjy6+quuTZXWmy9
	ahgMK2Iqt0degws2nWYMo5SFtVjbk0IvO3I1SMAuiERgPNkd9Vqk0y0JU+7REtcBmZtoUCAbGyI
	zqhciiMQimPt/oQv9DS+1tUNamxm1L1Q8nqwLq4rOeGCP03bKEhPP/0qzrBO5r76bQ5rYGKzDTY
	4TYfwDomOuIPBpg+EUrPhAFBnIRuAuFusTqbK6aEU5IHd3E9Ew7Duaq7I46eJJMJ5SalJsO9LVX
	jRaMGZu32tRdE9E3zRggFnenYFhrcWkpZeiu+dMKS9QpSZMinbJzt1T5OEtXeXff7LkbAA1EcHK
	bqNah7olfsjTO6jJ4Q5ZEDN4938xCHGx25LU2p/neuW2womSxWiqsyH6TANwy
X-Received: by 2002:a05:6512:ac6:b0:5c3:9d33:248c with SMTP id
 2adb3069b0e04-5c3b4ba60f3mr194520e87.58.1796771491115; Tue, 08 Dec 2026
 15:11:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Tue, 8 Dec 2026 15:11:20 -0800
X-Gm-Features: Aa3M54okTx21-Ffiu36wBGxZLE_oevtUND0cwLJyJZRnsVBH8txe7fqlpcrgCO0
Message-ID: <CAFb32_BxsC6poU8ctKLP=exBLY2WBOpt-01CaxNsiDGuWnkhMA@mail.gmail.com>
Subject: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: linux-mm@kvack.org
Cc: hannes@cmpxchg.org, yuzhao@google.com, ryncsn@gmail.com, sj@kernel.org, 
	damon@lists.linux.dev
Content-Type: multipart/alternative; boundary="0000000000007887bd06622776d8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CF1BF1C0013
X-Rspam-User:
X-Stat-Signature: 4p8jseojxpn5a9udiod7f33gzze831xu
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796771492-73725
X-HE-Meta: U2FsdGVkX1+r5j0ViagEqn5MF6k5rO9JS1lONpYy4g98ukRIy3j3CnlUmy7IBICyxHt/CoSjZ3+YoaXQKa5Po12d342rO7RntUUWFUsa+U01Y7zQudekRjLUbDhxf9lcpANrra+cAL9ZQo3DtTkpn9Z8DXF25c9X63ke42nMfCRru05kH24if7n9FB3zR6n7RkCv3J3IDcgIgRbYmZ1E0YmbXTVrrr/W3pjljgfs2pyeUsnQIK5nv79WqxGOT1AGtrTn3hqQz032Lxika4XFf/gQP/U3okPIDQZ/86ox2GGwc4V2PEADOfis/djek5x/8WJ1yNUz7f2fpe8WFvKrnTeprsU5YR8S1GZxbfOw4dToDKBjfbeQeppxAEOD6lq39uZzjBoPYloey490REhzTPCw38jgX6MJHmEPmEX3ju6JSmrQdiKQMzMjdUB0Q4yB2M3BSb7KGgqmhxx+s1s5C5zHMZqG+rs9QqM8925CND2Tw3DBWY/md1fC296J4UCD8Kr1p+tg8j4KCTQedy+oWAJNvvsnJQ8I299f02QLFxkgRg45pGsCJDd5A8x8mCZvqOx5cSJvHPpw6xr9w01tW+Y9DTE/0tjK0mxmvhvKQyNvaoYbY/AY+g6fa0BgWBdPV9fcXJIBNYBrStaRWXu/8+F6Q6n/JDM1anQEAG+gCdGAbXrr41CB35if728n4P5hDpqhCgdvF3g9Az07W6bmr5a/pd3B/PJkgAD8q9uxKdk3lCOjh5cyFkmdPA89rpm7vB1p9LhyjrI58ognr++QfmOARCEhEvZOHYCp5YLqbqdf58JJPz670/UGV5ZUo1xyMxP2l8Jg+PpZiPWl79XxW7xKboxNkJ6JQUE2bOJ2zTUSL5ONk6P8dRpM2rFfSGCA56cECiNHB+tpA/Di7vps1QcPKxMQgYRNXaRI8nzDdlTNThFdQ9Uv6U8KC91HdjQqH4TAosKLK4D1bcGgPql
 c7TgiPMr
 JODhWdSVgUCi7RIDrdxwnQxXLZx1HP48SowEfdyRQBEh2COx9wA45EIW0geHVgdA28zIRVi0yqHTGA9xT3pxkIA1b2So/ejlHPtmYYSp1BFLBrZ5vUglSl0e6V2Pc1fuXVFiOXikeCM/EZ41FsFOiocrMbmozesxeKi+coBDHFIf4uR2QLH02Qwe6ru9Zfdys7OVvFifbC3Cn+F41Os+cqPTSG/p/xUB6w84dY0fVB2hDw+8bnCnQeH8/FxFdwCekYWtcZ+NoXKMB+5WGsS1tgiV3S9ZlagiqzHgf3YDCsz4tnA4K345Myuk7cJijPvc/ZqKCZKWePIzMUl+lKqQGpbLVPJZAXzjZogFnNBj5EoViVcWEPUOSgOLeOvSmMlu2SUMFBGEGbMATCw72oXE+goYywwR+YGk0gtKh49J+tplg30aGHl4AW00ECnJmjKHW5UOTFk4q4GGWFTCPKv0Fb5VOVkU+9f1L7eHb5KmWPDMZZh4xZcyLf9T/BNPX4TJUmLSfEj9K9TtA4TvCDRXICyRIOS39CDuiN3k1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000007887bd06622776d8
Content-Type: text/plain; charset="UTF-8"

Hi all,

I found that a DAMON memory PSI goal never throttles pageout under
MGLRU, but does with the classic LRU. I'm new to this code, so my
reading may be wrong.

From what I can tell, PSI counts a swap-in only if the folio has
PG_workingset. MADV_PAGEOUT keeps that flag only if folio_test_active(),
which seems never true on MGLRU. The classic LRU activates a folio read
back from swap, so the next pageout keeps the flag. MGLRU doesn't, so
repeated pageout of the same memory is never counted.

Test: keep 4 GiB hot, page out 256 MiB of it and read it back, 3 times.
Value is cgroup PSI / swap-read wait (bpftrace); ~0.45 means all
counted, 0 none. Median of 3 runs, round 1 / 2 / 3, mm-new 7.4-rc4:

  path              classic           MGLRU       MGLRU-FG v8
  MADV_PAGEOUT      0   / .48 / .48   0 / 0 / 0   0 / 0 / 0
  DAMOS vaddr       0   / .41 / .45   0 / 0 / 0   0 / 0 / 0
  DAMOS paddr       .47 / .48 / .48   0 / 0 / 0   0 / 0 / 0
  DAMON_RECLAIM     .27 / .35 / .40   0 / 0 / 0   0 / 0 / 0

Redis: 10.6 GiB, 64k GETs/s, hot 20% of keys moves every 2 min. DAMOS
pages out memory idle for 30 s, with a 128 MiB/s quota, alone or with
a 1 ms/s PSI goal. Steady state, 2 runs:

                               PSI        swap-ins   paged out    worst p99
  no DAMOS                     0          0          0            0.36-0.40
ms
  classic, 128M quota          8.6-9.7 s  489k-518k  103-104 GiB  0.88-0.90
ms
  MGLRU,   128M quota          0          464k       102 GiB      0.86-0.89
ms
  classic, 128M quota + PSI    1.0-1.2 s  81k-83k    4-6 GiB      0.58-0.72
ms
  MGLRU,   128M quota + PSI    0          445k-575k  98-101 GiB   0.86-0.97
ms

Is this known or intended? If not, is there a preferred fix? Happy to
share the test and scripts.

Thanks,
Arijit

--0000000000007887bd06622776d8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi all,<br><br>I found that a DAMON memory PSI goal never =
throttles pageout under<br>MGLRU, but does with the classic LRU. I&#39;m ne=
w to this code, so my<br>reading may be wrong.<br><br>From what I can tell,=
 PSI counts a swap-in only if the folio has<br>PG_workingset. MADV_PAGEOUT =
keeps that flag only if folio_test_active(),<br>which seems never true on M=
GLRU. The classic LRU activates a folio read<br>back from swap, so the next=
 pageout keeps the flag. MGLRU doesn&#39;t, so<br>repeated pageout of the s=
ame memory is never counted.<br><br>Test: keep 4 GiB hot, page out 256 MiB =
of it and read it back, 3 times.<br>Value is cgroup PSI / swap-read wait (b=
pftrace); ~0.45 means all<br>counted, 0 none. Median of 3 runs, round 1 / 2=
 / 3, mm-new 7.4-rc4:<br><br>=C2=A0 path =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0classic =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MGLRU =C2=A0 =C2=
=A0 =C2=A0 MGLRU-FG v8<br>=C2=A0 MADV_PAGEOUT =C2=A0 =C2=A0 =C2=A00 =C2=A0 =
/ .48 / .48 =C2=A0 0 / 0 / 0 =C2=A0 0 / 0 / 0<br>=C2=A0 DAMOS vaddr =C2=A0 =
=C2=A0 =C2=A0 0 =C2=A0 / .41 / .45 =C2=A0 0 / 0 / 0 =C2=A0 0 / 0 / 0<br>=C2=
=A0 DAMOS paddr =C2=A0 =C2=A0 =C2=A0 .47 / .48 / .48 =C2=A0 0 / 0 / 0 =C2=
=A0 0 / 0 / 0<br>=C2=A0 DAMON_RECLAIM =C2=A0 =C2=A0 .27 / .35 / .40 =C2=A0 =
0 / 0 / 0 =C2=A0 0 / 0 / 0<br><br>Redis: 10.6 GiB, 64k GETs/s, hot 20% of k=
eys moves every 2 min. DAMOS<br>pages out memory idle for 30 s, with a 128 =
MiB/s quota, alone or with<br>a 1 ms/s PSI goal. Steady state, 2 runs:<br><=
br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PSI =C2=A0 =C2=A0 =C2=A0 =C2=A0swa=
p-ins =C2=A0 paged out =C2=A0 =C2=A0worst p99<br>=C2=A0 no DAMOS =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A00 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A00.36-0.40 ms<br>=C2=A0 classic, 128M quota =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A08.6-9.7 s =C2=A0489k-518k =C2=A0103-104 GiB =
=C2=A00.88-0.90 ms<br>=C2=A0 MGLRU, =C2=A0 128M quota =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A00 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0464k =C2=A0 =C2=A0 =C2=A0 =
102 GiB =C2=A0 =C2=A0 =C2=A00.86-0.89 ms<br>=C2=A0 classic, 128M quota + PS=
I =C2=A0 =C2=A01.0-1.2 s =C2=A081k-83k =C2=A0 =C2=A04-6 GiB =C2=A0 =C2=A0 =
=C2=A00.58-0.72 ms<br>=C2=A0 MGLRU, =C2=A0 128M quota + PSI =C2=A0 =C2=A00 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0445k-575k =C2=A098-101 GiB =C2=A0 0.86-0.=
97 ms<br><br>Is this known or intended? If not, is there a preferred fix? H=
appy to<br>share the test and scripts.<br><br>Thanks,<br>Arijit<br></div>

--0000000000007887bd06622776d8--


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78678606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=NM5gkaWA
Received: by kanga.kvack.org (Postfix)
	id 833D56B00EF; Tue,  8 Dec 2026 18:16:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E4F46B05B0; Tue,  8 Dec 2026 18:16:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D3F96B05B5; Tue,  8 Dec 2026 18:16:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 501A66B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:16:52 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 37B3E80273
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:16:51 +0000 (UTC)
X-FDA: 85522377822.02.B886E73
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	by imf02.hostedemail.com (Postfix) with ESMTP id 546048000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:16:49 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=NM5gkaWA;
	spf=pass (imf02.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.208.182 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796771809;
	b=nA7p9Fn31gqFS2f96D9/kxho4QZN0G2pgWxuNmgkvn0AzY/yYeA/o/vDzi1T2vWZE6ENUO
	0xmv96Ik9STIDpaExF+xAuDNCGMUvIq7X5tfUdbnBa8EjYH57iNTqcEqg8taKvtw1DaIfU
	S1KSQfVA4zmRqvCweL0wn9jpipeqRs8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796771809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
	b=qiISVkHWvWWwqK1utUsgg1c14x6vDbR/jQm0qbpF3trkWcAuYQ4mEjLT46zw4s31gIh4vL
	s8+SuQCFdU1B3pUgoCRd6a0tXXGPi6hBfEp2aLhLc32cAv91LsnRJkU2Tl6EpzHCgHXskd
	+9qi9gg0epbUnv4AmNWEDXToKnEbDXw=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=crusoe.ai header.s=google header.b=NM5gkaWA;
	spf=pass (imf02.hostedemail.com: domain of arijit.desai@crusoe.ai designates 209.85.208.182 as permitted sender) smtp.mailfrom=arijit.desai@crusoe.ai;
	dmarc=pass (policy=quarantine) header.from=crusoe.ai;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b03abeb440so1775341fa.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771808; cv=none;
        d=google.com; s=arc-20260327;
        b=HA48PTreVf0QrD60UE3zYXLqAL+yM6ISxFOoP1BjL96HU288fexiiV9FmHlc+y91is
         hP1obo4F17eaDe2eHKF2EsiubVqe28MwNNmlOY7CXfoVJLGYM7CIVZ+DFEBOrrqVFNN0
         riVzFwyQjzczCZsyXKeOgdwk2zPQCPApiY25WKFbASfYH9Qy1M+S9UFPdio+DR97kD/B
         M8wFb4eRcQ3jpARvz/8G+M3x5RW2OTXnDe/Clp78/L2kjlASwmPrYWXglt1XgDpM0CeR
         K8Y+JNUe3sYH9Sp30EklDaZBBuBZYxBvp+agbd2H2djgwHef1i2DVneYiAgoHllnS6qb
         ImHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
        fh=evhAOEScNWBByOTMK0B9VyhAb3xTWsmAIkid0g6nf2A=;
        b=U3l+Hp6POv80OgpZGMYaCkKayPeDym/4uIYv1QOb3EJ5XUIy6wxuWk33N3bADuGYRd
         1lRe9zJlXaghv5pkYBO5cc3DbG46TJNnr0mrg0vGqVrLdPXcOGppLjjDmiXuEoiDxlhN
         wNVA/ujq+LZ5vHNXZkcTPpg6f6gj5GBL8V3TvsHojI+JrBoHtPGs/SWoXgufxa0iQaAh
         Dbbf4s3LR8L25IfynchlRdYzrfDL9ImQq7PkzIuEqceOiWE8oNRxCeguxT6qZXUxBCiO
         CiokaQ0/Rl3W+iwpvYtOroN/7tVI1og8OG6WW3bbGE9x+RJDcms609GwbBO1HDbaWwT3
         oO1w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796771808; x=1797376608; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
        b=NM5gkaWAWwf0sWeVNlUzX4Vm9ThX1CAL6u1QlA8Hn3DcfZ8Nv990mS4MHoTuyC/zju
         RjLgvQ/hrwH89lidnnk786NtEkYGnGtmtqY90+Y7BkkeWV10i3y4CQUSqV/P6fH3+72Z
         323jhC9i/D12Lx8QD9lR/Ze14fhQJoUto0MzToYZCokCT/41aNyTj9ui/Zqw+B1XGMTt
         MLbKwQnpBDFe7qD9ozknRfMGkzG/Q+rd0p+GH3MdPlwoFKnTSMlOqjubruzc/UR82eVR
         /kSQkEjMC+k6WidXQ3kcL9MUt4b3s4HeqXV7PdmensIg9pr/0KVkJifJhjhquGectZLZ
         R63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771808; x=1797376608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iTqkDmtzWPodczf2SGiQoWmGaTJxfyBDJUgc2vffETc=;
        b=tznexPHEkhabHLGTwlcVuKJEHd3dV1V6pMsJa8MTSOnFp+SUZJlsCuEGJSjY8y5kZy
         dgBCjwsqIPXwwifGBRHedZOi0FP9+0ZoHzaHxZYUicGYyuinJ7R3l68NxL5tMFY5ZhJo
         0EwFWv3BMEi+gNgbltP92Ox9/XfJTDrvOkXgqwmbp8Kednx5d95krRRIsUmZgX2rOZ97
         0m8MzBa/J890LHiWIB06gGcXn7vNowFnuAmQmeCl9ddS075n43AH3rtHyQfWllsQ53TC
         mWpPUGkpuE+HgpIVR47VLuN/GpDFt2i7uN84RQbuRzM6yhLrUHBOO3VCrsqeWL52F20k
         vGIw==
X-Gm-Message-State: AB4q+uGgEHxR/9ESAQAVXDh2FVdKeM/pQRzyM/967VqYjgHLK6KIQYn7
	ulUY3hMFtBiqvQONazwbSg8HvG5/ac1jRwtB+Z0vK73m0Pxp+uxccls4lxpQNB6Vfa4X4Zgbm8J
	+GJKQz0nyppzXO/yFAieJU0hQM51riDH6adu5gp9I3N5wnJLA6qudRtUuXA==
X-Gm-Gg: AZFdTZf2dQCELukQ1kmU5eTrlnlg15sXY/2qEwE8wBTH9OZndNE9NhJdYqcQO5gAYBZ
	b1g65eirkoqV0zBHEJoQ8dJpEwkEr3fzRIfrrfRfXJAw27TItuXlxTpvLA6ROZ9VNxpzgeIaP1s
	nSv7poETLdpk7GZKeP9rqgQEjJO9ubBhu5vxcb2BUVCioCXmqHQunPC4MKT7jG0NnjL7MMb8dhk
	j3OPdR6t+zV00cNYjGceh9y4q+G1KeKRheKjJLIFw5ux5EnmpEaIfG4x5LDwIRYnAJmEqkmSDJN
	vmgG8Pw38RAvD501z6QoddPRoL9dZ/FPlSyWbxOaHKq2E6Rn+NUGye8ZsT5glrSyYxlwQDj+vfD
	7xfGiQG6MmqoLcBM3dBtv5xkP20G7XlL3WCuTbdF3zJT+6Su7dMBZqqblztk=
X-Received: by 2002:a05:651c:b10:b0:3ae:64bc:8182 with SMTP id
 38308e7fff4ca-3b04461b6f4mr2259071fa.1.1796771807678; Tue, 08 Dec 2026
 15:16:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Tue, 8 Dec 2026 15:16:35 -0800
X-Gm-Features: Aa3M54qMgIWPX_med2f2VIWyuH5YaH8xElVT3yYbdwoAf_UBbQb5w5Ohw_7kIus
Message-ID: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
Subject: MGLRU: memory PSI misses swap-ins of repeatedly paged-out memory
To: linux-mm@kvack.org
Cc: hannes@cmpxchg.org, yuzhao@google.com, ryncsn@gmail.com, sj@kernel.org, 
	damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 546048000C
X-Rspam-User:
X-Stat-Signature: rrxd84neqp3yrp1um1mkm67u5discdcd
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796771809-738258
X-HE-Meta: U2FsdGVkX18oFmhA9TjLsZkT0UUL9b7ky/FXjNZe72uYd0H3ynmWY/SL3pfnVKAomthGiHt+xWjS6Ib9tLs4CnYwIFY7a1DLcQqpgYlFqQMIJxLm/ub7ARmZ1B+bbQficxr89wij545WAyoupD+iKdxLWiWFsBsANto9nMJhcwp6R3OeY29Xywo160dBFnINm6PE8j2BdOkaZHZpPB/2dxvG4PRzTK9YWMpq5HUmW7CngB/BKvS63TWDmSKVKh9cB9bjpZHk+AkP7K2DbDk/jbD0/Lyf9T8+u2gw5guPK+hAKg1wNJfejaju22RekP+gy7TYzOzcIkdJq1GbOdwPze1NENRE0jKdywrYpB4ElqtsK6MN6OnEzncId+yDQAdupTWV56C/DCw7/xPTBRak/KlDcIKIyixRSdKBfHto+ncGWXzBLWd70942CWsX5AhKcef7joGQFzU6aanOAYu47LYnRAwfAEPwsqnxBtcQMImiXY20togQyovdRJRH16yud/2I2sp2epj89EPtnlgxr5sZ6AhhzLFYgagmC3/BwkYkmvTPEAlXVroGrEveaawY73gEaWGYKVnldqKw4rMoCVGWHWqGYq8NdLP6BI20VYou4En4hSmFL251SDoJV/GSrDWGaZFSSAr6QfHE4NsqggRNstOT3J40Gsk4P5A1K/Gx/uEPN2hKJfn5X7Zvy2Ll4IXnrhJCVza1oi8+j8gsJ3DK3I+VKAxHf1gIu5Xa023xWFkHV/ebTL7dREE9jKiePWvBqHVB309PZyLNySaIMR7P2AXYNFFhw5eTixR3dE5r6GOfj2ZzXbxXIRazDuuXNFfYpIUdCo9As+3odryBsy15fIq32xKgmfN7HjGJOc5jZ7g30usvHuA4fawWflyW74+Nj28YdzH9N2NF4Zv4t3aibDC2L94s4zG2UU3eatdmjT+g/Y8PsvJsxpJJY5elMioavw4rfM1YnfI9Mzw
 Uzd8fHwM
 /fxIz+wo0wTXVzfT/jcjGlrxdVK8p0sXdkQBSbifoy8omCDYzU56uOyBEgs+pUatKkPMqhIXABBB0i9TH0YKIyH2vPSbglWPCZEpLGSlOeA99LCZRSB0l03s4qFLFDPWVVIulY/f0faOVH+DP8L2qKwdjUgqV153VA5Fae0GsvAs5LLLiMcta0hDQl6ekfn4SrSueVP12djp58Sdg+uWwIhc2jyJU1pbgfX76pziMdfperg9fjsqNrzsOSoi12v+kUdUWqReXn9kq4gvjK3LIiCHg47qIwuxeYd00Zhxa0r+EqAAykZnzUt2U92/LDqyBVGChthvuHaqUquD1K25keU3aEmVEIecNYCX81lDw+z4hQZTIn5gy39aDpjhsyHrQkxKdSPcUlVN8YSLw9lJH1EEVd/zRdmriXTaYKTqmzFvWyRi7NJNNmE8pBUXzX4gM0tgvfTVsn2LDFJk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resending as plain text; the first copy had an HTML part and the list
rejected it.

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
  no DAMOS                     0          0          0            0.36-0.40 ms
  classic, 128M quota          8.6-9.7 s  489k-518k  103-104 GiB  0.88-0.90 ms
  MGLRU,   128M quota          0          464k       102 GiB      0.86-0.89 ms
  classic, 128M quota + PSI    1.0-1.2 s  81k-83k    4-6 GiB      0.58-0.72 ms
  MGLRU,   128M quota + PSI    0          445k-575k  98-101 GiB   0.86-0.97 ms

Is this known or intended? If not, is there a preferred fix? Happy to
share the test and scripts.

Thanks,
Arijit


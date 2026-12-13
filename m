Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 270B5606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 13:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmYurPdQ
Received: by kanga.kvack.org (Postfix)
	id 0DEBA6B00EF; Sun, 13 Dec 2026 08:09:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0692E6B05B1; Sun, 13 Dec 2026 08:09:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC0486B05B2; Sun, 13 Dec 2026 08:09:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CB8B26B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:09:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5464B80E0A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:09:36 +0000 (UTC)
X-FDA: 85538991552.22.D958F04
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf27.hostedemail.com (Postfix) with ESMTP id A65C24000C
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:09:34 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qmYurPdQ;
	spf=pass (imf27.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797167374;
	b=C/v0VXWw+aCsumlIfrPbS8XDw6GrzuXFdvYOt5MdfycyLhmZQ7/pu8Xnz5zZnMeKBsXcCC
	bg16SGFdBmnDMeZxNJzGC+ctvVmHqSxdVARs1HbQTY0LVEIBQD/2ew4EpdiYSqiz0yzmEZ
	yXWAYIca5exMGuto4sLTeeFY+oOUuZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797167374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=ekRHoOBJJpCICR9meSwc+qPFgOlLlmtN51VD7hMxc5Y=;
	b=kvIQnFhLiZsCDnmnzDaVfmMdbwuzl4mJOEKHywz22vA2WE0TfRyjUPTk3TfwTVLrMz4kR/
	rr1Tng2+aCEKzfrC1d1iXZpJHPLa/bnSZRqulsJmKrXzuBAwlbkRxKJiprmIBsjta2L7mW
	xXMc/yB+1jLZuew/SG/gOvpDeMIfSQM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qmYurPdQ;
	spf=pass (imf27.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so5431655eec.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797167373; x=1797772173; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ekRHoOBJJpCICR9meSwc+qPFgOlLlmtN51VD7hMxc5Y=;
        b=qmYurPdQ5s8Csn9RMkmQLdGwpO0ODNgck+xQ1wCKi5QQgxJ8JEJVu6a7siHu3Uxq6x
         3YRDfZmTlGyqQ1kMJwSYxg80AWzGh2Nmxu6dVx4L7yPDV0bor9x200I4WHnrs929OGJR
         02AfAcdgGK/wckirOStAR8LrI8HVTWFG1++ekqgMaISSYdxm+XGqSWhC5eq9trM67yTM
         dELMdZYQVR61v8/HPi7x5BPvnucAh09n9Xwf6B4wG4l/bJhxIS80XK0f34TQNHVM56vc
         k1/rGN7IRkN/vfhCzBTvWERxCm+ClQq88SeRnnbXB1mUpBR4zxThxx70tU4htBWSa9au
         PqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797167373; x=1797772173;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekRHoOBJJpCICR9meSwc+qPFgOlLlmtN51VD7hMxc5Y=;
        b=1Zrv6xLzPlWN5uSYcc1xW2SsZN8A/7cFF0ED66PpnJdEylOfI1ZNbPuHrW6auGLXrJ
         gNuwjk+vtq+ZAU8g7oPJr3Ay4omO9jJ2Okoh7WZN0D3koBJfI+x3qi6Z8nmF5gs30Qss
         c6XR3Ep0hEWdLJKqED2vVWjlsydEAtAhSH26WEEkJskQBqZvf5NNt/rqhR06fHqTEbnL
         jjhjYJpdA1cMdi990IN0Km47iEnVcEQxGCzF0bEAHYlMt+v85aCdpllgGS/Zu11uy/KH
         jSkvEKkZNKn++5IAQSYURRft6brifIgr4d6hkbQ4IkAA71ut1kotOJQ3kS+ZzTNtXfkR
         ybnw==
X-Forwarded-Encrypted: i=1; AL+hErG77HrdwPLOPJhR2ccK2mIr7VMiNQ8jhBagEeWg3kFJxHh0JSz3yyW1zEhZOOYH8J2xqcx55A/W0w==@kvack.org
X-Gm-Message-State: APuU4Z/kmDanDJrFCBux0CHpg8nyGtG//vpgMV727qhd28uszUkCk0Lu
	Bm5Xz+gmY2Y8OVVE3kZRSpkVSc9nR1sS58dATU+0C8o/kB3dMJMEkoaU
X-Gm-Gg: AZFdTZc7wCaAvxutq8B0s03O5mLg28hiivHP2csNTpYVhOypbyjjiZyLrAfwJZjagTm
	nZTO/uwCNV2bQ2xq0hUEmKMyKMS4NSiOD1OArtbWso3/NmThf0ixYPGUkHc+X7suDgtpVS07Vpy
	dcDTN8Y8MxK7Pqqgnzak4qvOssIgNhNjnJYJomv7TDNQADuWmjdFCzPhBWGL3Z4T8ErdA4wIdhG
	bPAEJ4Ceh1Eg4vpydF7xgpEb4YEQ3sYiaIABKoZuAzUn63ukxy9G2APDfoeU39n1WRpBdljS8Il
	KRV7l3n+4J7vDHG6Ll3MttYC7iLKyklkgsx11XWlx+ZXoeRKmC1LetTwiLtVHibWaMhQw0velrw
	iNnGAP94T/S7pJX+MZNB5gPcrX0UrHbZQFdvvfLHUZf4D7fUlzp90bl2sCrds/EPAJFIHBF9dD8
	GGAxcTFRCcnbsTOk6xFIC64AoU/h0m4SMLbQPZCH2QXBfZjIlU1EKwVUV903qTveJvK4yLWZYdQ
	cKDNOx9qJElNf/jb5dnAs6x+nv+XlKQBJHn9LHidZzgiolg7iBn+LZgXSfWAbh15hAgwhhjfA5v
	IxmhUApRNCxFCFPGvF3UeV3/P8b9V2XOqA0SU60ZrYB4Hv4d
X-Received: by 2002:a05:7300:1486:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389f6340974mr5387984eec.15.1797167373249;
        Sun, 13 Dec 2026 05:09:33 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm17152572eec.24.2026.12.13.05.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:09:32 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <7F416D95-2BA9-4150-85DF-21FA3DD5C256@linux.dev>
Date: Sun, 13 Dec 2026 18:35:15 +0530
Message-ID: <o6aptjp0.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org> <5wx1v9aj.ritesh.list@gmail.com> <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev> <qzfluc4f.ritesh.list@gmail.com> <pkv5twp6.ritesh.list@gmail.com> <7F416D95-2BA9-4150-85DF-21FA3DD5C256@linux.dev>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A65C24000C
X-Rspam-User:
X-Stat-Signature: hqk6c4h5mmf7pf61xyjyczrsr1yu4mz5
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797167374-715060
X-HE-Meta: U2FsdGVkX1/BTrluqDV4aELMDVbneBxW3nkp2pGyjG9MZLyY324TKX2a0Y68ZrmnkqKRm6GMyA1B5oVOv7+cvkZqvTsbWOg/Ft7pa0Zr5qNjHGaZxzA52IrNenlNYntpS+cA3U0QI3aVpAtCJVQXX2x0ZH6Y27r/s1xu9h0ORtheC5DESrnzjEiJMzCtplLWC1IacaBoGVNSA4G9nLFX9+m64NYesdZagzQVH6kP6T+ViUulxBan2uZ9mKsw1Kj9F0FvpJ5lS9rQ49q1y58M0o6lsrMQviZmrbwbsiQ2BtPNrO+h/hrBMMic54bgEHzkqxWZc7F07kHbuxBolzoZJgk6EjHFA7cRe4H17OHPk+e0yG6F/jxOiWGTMGE/NsvDDV3znBY9QWS6WRDQAv7B67UD8oq9tXivSPIlzANSe0IIpHKvhl+4xclC9W4fgj8+//dMxNgMkzmmpEGRs6lRTosh638CIMwu+BQkJumDraQ2aSFJRm7D+uiwWwTDUuBp/a7AIhpPm9mQehF++Y0csjRV2x5XGdqbsmdMyeG7KCGxeHkrYP+T6xYCt0nyHMzvEROcR5mkMa+XNrLT3ZTuVY7ljsGMyWZrdcI1FYhuUhGxG0F7cvBeOALDKahJCA8MiV1ZVC5ZahJqa9JG0E2g/ALgJyBlHsjaqMgGv47EUP++SLR+Ov9SbsNklBvzrgrOS3VTjJZ0hXATb9mh3tbf3jwRRP2zQIt8ZnmGbxZdSxdbY2H3I7Vo9GcTjnvV38eIWYMUbGkgBMHUKMoGwcbvgliKvjSzhgP4DxgVZyN0cTCScIQqnsrHd+9pMY5J0jNsYOC0fXg+bCCjBfqnl1OYHO/fndkqTPxdCrBxkSCkO5z59etzuJoczbHmj6I9cCmPLCNI/wKavG0QlhfvtBUAXsUaAA6IvSHR//GMVm5ZZy117Pa9caY/VYTtkOyBFMpESZFkmt/s9SXLrCE+sLd
 KvX5sQdI
 uQyl/dfot6FCm1KAwJ0NdIyWOHt52eMp9O9rabc/D1w2hKk+g9D4M1JYxRtMxX53U0s93qq2poQMi1SNIccVoKYI2kQtVjmeZF07vcXF4wQO2N8XDxwuMajbWg3IUv3gsHVrlkObKx08EsKsTsraCDnerO8BF2bfr+mQdg76/4maNBJ6hg1hZdvXfnKXyV/vera0OyccZhiemzg7fWZDgQvF28gW/RkmafKWsloYZAJn15Sy9/iybt40JAhfU0ize+IBEG8p1MyS7IWRFc/j54lFILG/khb4qyGiYX7u4y5pq/CLqu+m6IPRQRrn8hjkRy93s8RoYw0sMUhUCG1YcgkffWTps1H6Y/9KdSabdVAr7MdqqjXuyBr+FbYhY52eUWTwZdGoZbxARQ8Q7JR22fbqlOUCM1wSK50DJ4ea1kir5AKuz1cVUBcoj3Zu7bHHmaBkI86V3I4T6i/Een1orlzF4lRXUExSA+mj36mA5l8pqBwkNUc1HqjiN5aHIgI8kwqBY9CYASAxYGHlobqO6LV/h5DeJtUoYHIYfxnjkEPdcd1NXvqQ5U+qsfcxhrbZiSiG0K8hwRa27qnvviRyRnym2Wnt/QZssWm3JhZ3cXNFFli+8R4gvoazMOkPjjrzrt68o+8tT5letAHgokoRYvDD2PYZTAZBv4ymjFmFcAtoqAXw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <muchun.song@linux.dev> writes:

> This is the exact solution I was expecting. LGTM.
>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
>

Thanks Muchun. I will address your review comments and send the fix once
patch 6 is merged into mainline, so that the commit id referenced in
this patch stays correct.

-ritesh



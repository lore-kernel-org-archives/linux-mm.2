Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DC32606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhpkGzvn
Received: by kanga.kvack.org (Postfix)
	id 773F46B05F3; Thu, 17 Dec 2026 16:39:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74B626B05F4; Thu, 17 Dec 2026 16:39:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 660986B05F5; Thu, 17 Dec 2026 16:39:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4058B6B05F3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:39:55 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C65EB1603D1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:39:54 +0000 (UTC)
X-FDA: 85554792708.12.4305528
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf27.hostedemail.com (Postfix) with ESMTP id CDCEF40007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:39:52 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RhpkGzvn;
	spf=pass (imf27.hostedemail.com: domain of weihsu@google.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=weihsu@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797543592;
	b=yiTcdDMka2Fm+h0pHMQnMCmpaQHAx1LIvJmKGVjPGmXDYxoCA6PGyvZXHNt2jvZn+n4N9X
	uXI06jBGDVF04kN168jeCq+LCLt2++LHEr47tn6gaIFSyycvvODrbznVJuUbc/CK97+vM6
	DpHV3ppbzY432zgBvn/JHdB709yLQos=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797543592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
	b=PqgxrvTfe+jDicnSDHdjw/nzxZL28QwuBc3MVq3LOkNYWgsG0dfqvcmZxVrJ1SrRPxdXXZ
	nDhl7FRh4RXs8kf8EDaZmrVue3HC8obzR25l6ssnEOKDaAJM3pYg5cOHR3XDkHqbE48SvK
	usAGXVwTo3S6p6Ua5Ks8T2yC9xg/Isw=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RhpkGzvn;
	spf=pass (imf27.hostedemail.com: domain of weihsu@google.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=weihsu@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so993846f8f.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797543591; cv=none;
        d=google.com; s=arc-20260327;
        b=hd3VWvfWH0Rj28HEIcUejZ10eSFi6Z9Wmv5IOGTYM+qaq1X63l9iF8Z3cG/ga4yzGf
         gjud6xYxcT02/fNPyWZnaU1iF8RM24mTVq//stfRwAlFNa+I4ZLVa/HA3i1hNKBRPsU6
         N32UtIq6yHl+TIbUbquRdjjfbmSul3NIrM+K5JcVxiJGuZgex30jG6ys64+HZsnxX8YV
         9GCnwXgLbtuKcGw9TMrg7+xBaAnJalaR8kTSnggG4vRLhd8lvs59Jx9UatrD5jyNwVfu
         XfbfGYOeNmeZRGqRF/DD3pWJt4aL4IPD6rx3E2EgD1D6qKMYHp5mbwrWmI6HzQh9PMtf
         MCzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        fh=3HvPFpJ7Utq5PFmc2yAEPRQrbEltQVrmyD0Sp00uLEk=;
        b=ndlmpA3WiuFEP7WFMu9PRlDUCe/rv0G4JOUsi/8efx0ZEt/GN1Qn7jJAWyBj8V0B2Z
         FkGB5mt01Z+e7R/CSmtE0AI5gV3XA/M/NqDYJ/+D/doKht96jda33A2hC1L6aaomvZiS
         pGRMtcyXccjtoCBeda0JEuBh/qyBK0nvIuZOI7RZudndewNRgPSoy9s9it3C7PZuubdA
         mypoWnK0FYZCo+OhPw8ulbwuJAU7v1KvAZwdzGE2cmGNoLgbokjjdGR2QwxmIq6yUJz7
         WsxNvhvP0NzzEtMjKhBW0xBz8+pjDCPlxGHKiTENKBzCqnaJZH+/OGBGON9nDzz0wn4b
         BsyA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543591; x=1798148391; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        b=RhpkGzvnDeHfc3vxgwov+Ef1J9DPDvGtHWYMSu1cTBZXpUdz9IF/0JvZtiYH69qNit
         xinM13+kPqLN1iSm1OwMpE7P7YxjEm2dzhumfxSV2U+oMzs9F3jp6K2Ery4UXWFo2mrP
         3RiWx3TlpBVEV6plYVq1g6NuBfBiQHo8U6d7ig64f5KQVB9Eg+xRsDcYJ2ahdxbsDk0e
         EopY7Dxmpk1dftXQ4i7MpaAwbyGnXM3fTJzl43SbjMy+GAt/3MXOoceUHJFWgUkJUbCm
         Xi7Jfjn2QGCn0vT0WzkdeYUZyTODp61kBkKrZnzO8d0ZEAbXJdEp8vTm1K+eTTSkyMte
         U1eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543591; x=1798148391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        b=z0NS4LQ2mlZK7q5+7OsIymU59P+4Emn/JbXkJOFVOfdrsZdbCv3NQaVl7E3pcdzXie
         Zzw2H5jqwY1kNsD9b+zLzqRsntLktpG/geIQFbatloKu/cUX40ieusyurS601O31pT0P
         wEh1yBY7otwiIMepkJGMXyPAwGkswco6VOMclS7icUYtBv7yohRQXH7I5pdGXo6iWgOx
         NBtZ+9+6P3lTImRDrdpAvszLRu4ovI5sUqfyC/EX41hqI2ctve8/IE/a5ueWYASoSY+R
         /jSHoec/8NYx3ANbk6nqioz1CAQcVJSe9b1zeVKHqQw6FM4pMTaiFAwlv0xpzxCm/r9C
         7qgQ==
X-Forwarded-Encrypted: i=1; AL+hErFN34YYMO9swEex4XF+VK4/XGlZ3QGpdNx0rN0mmm+7XcM6VBeKK3T9ljOXNvzaW6C0EXaJWar8TA==@kvack.org
X-Gm-Message-State: AB4q+uH3waVFNImve9nYIH+5xQj+sF7MUmpd/FxVcJox9FrK1NQxn9C5
	1qzVv4Pe/3yzVxW0oOalz67SajtUR/R8xGmlHN0sa747us2mj9fUKE+2s9zSQdRK9xyNnwQ6YDd
	ubKC2afRxfdKYlT/t8ZEMFTF6nx13CdKoRKKLa2T0
X-Gm-Gg: AZFdTZc7gVX0+KEi/OYyqDU9j7LJW3MBOTV9tIGWg0/XSe6TFj3xRuZTwlYvC3wVMlo
	C3XI8fFPz4uUHS8Oz/yC5uU2W0gkXonjDbC+I5Lof/wiVk3145GSiJ5VaSlmXZvZjmYSc9RdgSC
	yHXKlEY74pYrH92PGZx3IYY1mqlDZT8wFsLym5ZHBafU+Oy6r66dDo2m55bDZ5IUADjwLTldWJ9
	Eytsb4NQ8IMO6RZZPPjgzXY+BKAXTtUv5Ezxk4J4d8ks3rj9+kIArDMaUgmzqjWk21upGpJNOz+
	6mBWCgXL8xg/okvmMf5R+NNgvJC11Nj+7HIKG1gxFxhSh+Xn9PW8fk226wQXoWjj62xFNmNIneo
	GUH3IwHYcXfe/CNozbNNFWhP4Rox2HteHdB0X7qR2+xB8sUqQryl8cmHK1TqokZJU4N0qOtepr/
	jwYKHS0u0O8Etu7VW4ouoitO/1gQZYRRjq2QOdjklFS/V07f6yOHaTfArKnC/evuets9r1Yw==
X-Received: by 2002:a05:6000:2dc9:b0:4ec:6361:e484 with SMTP id
 ffacd0b85a97d-4ec6361e530mr4896809f8f.25.1797543590833; Thu, 17 Dec 2026
 13:39:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215015244.962018-1-weihsu@google.com> <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
In-Reply-To: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Thu, 17 Dec 2026 13:39:38 -0800
X-Gm-Features: Aa3M54oxuucNhTq7Uo4Zu_ekl76K7PTZEadRMqwmDhjDAS4zBrjnKbDrfsU_oZY
Message-ID: <CAAaw+0UBA_4WxTEFTm1b0QEX7Svzyj7Zq_T_tnByGs6W82Cyug@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CDCEF40007
X-Rspam-User:
X-Stat-Signature: ye83ag3ubzytoa1ny18swprdtqwibggf
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797543592-985599
X-HE-Meta: U2FsdGVkX18In9+Zbjgws+9H7FRYDmBfxPv+pLaDhiRjLo/uhG2tzi8oRj7FzLWecC+N79zJJIBaTSeAacROSqt8ovJVAPJZEnBIuT+WsntWdNRYxB+9bQ80RM5tNEP2EDIjHJxpj9FlQ4xQoK6C2l6KR1xyxSQbWsnwOdyqA3INef8zk+88pyUpF86Db0gY/MjkbViFWNrH7+nt2cfwAPzicrgDiVJ/M6FRij5XEi+SjgFarSW4jGVKfz9EXQt4FAk0Q7UHNlvKqs0D8wmF0/5HFbneYGoly9jPUVxVTRw5JptexSZDSTV8YO8x2B6q2rOB4p5the2YgnRXAmLn2pnUlEHye1DEbB4rWQmKBA2ePoGp6aFzibHGXlBeGjZqELnqkk9pnCrkrRzs0JySCrLReKShjnsTHnXvS+Va5wpiuWt1N0GdV60jBQSQsLmWkOFahYPP49c8DLjcdslG4fjZ+hjSYCskVVEc3J5owJIdXezohAH9QV5lJaVt5Sba5U7IkAMooVnu+hd9B7jZuagTp+8N8e0XaUFlLdkQd9g3wBLiFsE5EKOO6BgPfaEIcvB+DDcjeRSZz+Aa8JNn7tnkVGw8yXNacianx+MwpDJTRzXccjS9TuKtVNtpgGgmvsklzq464Amy03jCcTbIPUGFcazaxPlkucnkCW0WR1b2mVsNgce0WiereUp0gaek+fYDB9jYKPFHqBZ5KJ1KkeAIaZurCeIybz+gRpzr9Ayno6+BE8zOxDMUJT0YBU3ay6n7kkpMcN3KNdoYigIOAZqMpF8VhptA9FgoatRoHxbV2TXNChRrN1bEmAZiuN4Pv7k2evK9E+8SuSw/56kWGDJNf3oACG636Oj6yfzxGzOOH8mAjO+6H3fa6gFTvjhA91+XTBj8oFTcYosVQXEq3zvI7nMHGE6HcAZVafAVwIYKve8kFDORB2AXB3QSEVA7i/1bYdDUnHPeWwMfiKe
 0RnhaHoz
 1Y/xC4Qhwr5HUERHzmTxm1TbVIkQ06kSofvqqlxgX8MSy3QX86InWAi9miE+X+urG/9xTCWDvNgejuAqqv7Pr5fNlfrlULcSwXdfsENodnKmwXBh1C/BsmSDeRjOUzJ2Mowa9dC+u0T0qKsJbVj9aaIvGsRg/yoKJIqOxSeCxkdwA7qZJU4hEJXJqn39PVs8hXJZD9/sX+lkeu1VybCplt/uEcRCv9aM7OgK0F1YpqnZPKM/8ZSoMlptmJhL3vlT1kYCn0TZA82/9REL88glR1uiz20Q15Rlxx8nIv9Yvs3a/lpqxhT5lRfMcHvKqYcG2mejSQ20oUGQShy7oOwoaZLITxNWJxhMidpxMAUrdDuSoeJju2mj/UGoh8ixy1KPlOgivNlzXxI8j9q9qQ6je7SqC8rvt1Yc+hSq0kYZgPVUVxeRl8C4R6U7BvSAqJ7vkBtCQ4A+rNygQUByLscICzwX71VRK5ibTo/g1GwZdjqIy/XOnCeepFdmX9YEYKjUL6seGPj9CxuPsqi0F9qOu4/38BbJO118H/0cvHeB/4WDFGeH3Y8SJOOQHQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:55=E2=80=AFAM Barry Song <baohua@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 9:52=E2=80=AFAM Wei-chung Hsu <weihsu@google.com>=
 wrote:
...
>
> Hi Wei-chung,
>
> Thanks for the patch!
>
> Have you observed any measurable performance improvements with this fix?
> Do you have any performance data from real-world workloads?
>
> Thanks,
> Barry

Hi Barry,

No isolated performance numbers for this patch alone yet.

The issue was found by code inspection while investigating premature
file-cache eviction on low-RAM (1-1.5 GB) 32-bit ARM Android devices
(running with MGLRU enabled=3D0x0001). So far, on real 6.12 hardware,
this change has only been booted and run bundled alongside other MGLRU
changes (including initial read() placement) and compared against
MGLRU disabled rather than unpatched MGLRU enabled, and broader
MGLRU-vs-classic-LRU tuning is still ongoing. In isolation on Linux
7.3, I have only run a build/boot and heavy unmapped read()/reclaim
refault stability check on 32-bit ARM QEMU (1 GB RAM, zram swap,
enabled=3D0x0001; no warnings or OOM kills), which I wouldn't cite as
performance data.

I submitted it primarily as a minimal correctness fix for the
folio_lru_refs() invariant introduced by commit 4d5d14a01e2c, where
restoring LRU_REFS_MASK without PG_referenced leaves the restored refs
count unreadable (and cleared on the next folio_mark_accessed(), which
is also hit via folio_add_lru() after commit 6cbdd9726fb5).

We can follow up with an isolated MGLRU-enabled A/B on hardware (with
vs. without this patch) -- or a small synthetic read()/refault
reproducer -- if you or Andrew would prefer measured numbers before
taking it for v7.4/stable.

Thanks,
Wei-chung


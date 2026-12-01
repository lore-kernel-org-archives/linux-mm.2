Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E7A3606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lJMSeJZH
Received: by kanga.kvack.org (Postfix)
	id 3D4286B05FC; Tue,  1 Dec 2026 11:00:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 384546B05FE; Tue,  1 Dec 2026 11:00:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 273276B0601; Tue,  1 Dec 2026 11:00:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F39D26B05FC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:00:14 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7A0D61C49A5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:14 +0000 (UTC)
X-FDA: 85495875948.14.0EBAA43
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf25.hostedemail.com (Postfix) with ESMTP id B86D0A001C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:11 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lJMSeJZH;
	spf=pass (imf25.hostedemail.com: domain of 3Ce8OawUKCIIvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3Ce8OawUKCIIvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140811;
	b=wKt+A9o+Dzm3vYAHXuH//hO7KVIRhibbTpripLGQIH7dZZ2VhQD4LFgb7oWxjZuq5+xV3H
	KORFN0W0exVzNzjF52npEqNEVVtsZBgqbx9n3OMqMcVEVEISa+K5NdlqIeQtmJ1L3Stakl
	BwofDLtfRS1AwjHuaiTXvlEpKuMWmnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=98i5ZSvV1IS/W4X+et9jOgNZdLmvy708F8UROIXqpgE=;
	b=mDpZbnLt+LaIZJIcwJ+3V8orownvoICEkms5/i1iMyvSaMJgNGMCJsP08s3tApdOdJ46ll
	WG9zAf6EVBW8ESiAl3dMD026IxMcOGIDgCw+DJuwCJZvCPyAXQT5bw0NP9b5fm/YTdCIlZ
	h/fynM6o10naxVK7cbrd6a+HkY+pWG8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lJMSeJZH;
	spf=pass (imf25.hostedemail.com: domain of 3Ce8OawUKCIIvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3Ce8OawUKCIIvzuyomuumrk.iusrot03-ssq1giq.uxm@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c49df8fe86eso859719066b.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140810; x=1796745610; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=98i5ZSvV1IS/W4X+et9jOgNZdLmvy708F8UROIXqpgE=;
        b=lJMSeJZHSgfuNWfdLNeI/qU4hCS2eDW5h4fuuX0ygyIgjh70VX7U3VtP+Gtn/8g6l5
         GvCDFWx+MOHPWqOYaEzm5893ha0Hk749D6Frat5M0iE2cwgf6WrsadGOmQv+yeAEzgpe
         wPptRUwSNidzjRkjLnh9o3lQB9tX8hKLNht8M8GAgU+O8/rjlAP46+FLJe06J4ZvyGx9
         GHLCSMzVMuEPexu4w63nMg7yJbiAyNHEL1fbEPmcoDUeS3pNZ10HUTUjNodYfrUVY32J
         IBOdsxsYdvMMg27awKAn4BmzPdMUwyqOl0pHO4pDWWwc1HUx6vaqSrUQD5UXrNJe4noF
         VbJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140810; x=1796745610;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=98i5ZSvV1IS/W4X+et9jOgNZdLmvy708F8UROIXqpgE=;
        b=QVP+x+ptNBeZm4PYNdFVl48IZllu4+9inTkNMpnM2vPTGADXO7KEoh2+toAWs5XUuO
         2f/pROSBhwH93voP9PdvFBHL0gVtkq4LwkKqjk00bvsYMaZcXeFgJp2Ooj1Kg2ni9tnp
         HPUpR3KleebAtZpFNbyVWb55XM8ZICGK15uiXTQS+DEuWOgyf+OEMlqt4lrsXp+Asq84
         cRtZW7879hjZNth8kxhrDv8Y0N9WLY1MsQKveMHTznYeyE+odGBISN+wplbN/x+Xlf93
         PULoFibZ7Yhd//UUeQ0QezvabyKKZJxbKpC1efNPKjPVA2dqdISgp/9l0/8KTeeW9jfa
         Wgnw==
X-Forwarded-Encrypted: i=1; AL+hErHj0fKVaIBI4wqw7VxmThgZYSjxGfOiMHZx0AJOc48o+uJHScACWdK06ikHkiTgti86qeCXmrpKCA==@kvack.org
X-Gm-Message-State: APuU4Z9aflkS/qFuVD/B2TiX5Y/JqlW9kMfXLWBfUzfpFQEaMCXGsW+1
	cBnG9BJzU1Y6YkvHlIxz/ij1CtEoHD2pyxNi14WvANnD5qGc380nUuWeIges3dT26CETTdo7X01
	4Rw==
X-Received: from ejcv12.prod.google.com ([2002:a17:906:380c:b0:c2e:47e0:7d67])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b0b:b0:c51:e06a:4744
 with SMTP id a640c23a62f3a-c51e06a478emr1120137866b.7.1796140809847; Tue, 01
 Dec 2026 08:00:09 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:34 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAObuDmsC/0WM0Q6CIBhGX8VxHRugIPkqzYsf/DFWiIG5Nue7R
 7nV1bfzbedsJGPymElXbSTh6rOPUwF+qoi9wjQi9UNhIphQnIuW3iDDROfocywDI2ZqXWO0tKZ
 ljSJFnBM6//pGL/3BCR/P0l6O85/uql+4KDRgmGO804QZwnxHiiAVN4BKoetW/qkbyEhtDMEvX TUIlG5o6po1grGzaIezsJI5B9oY1OVsZe20Jv2+vwEn/hEZ7AAAAA==
X-Change-Id: 20261127-kasan-poison-pages-cf4b85cb7046
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
Subject: [PATCH 0/4] kasan: introduce page-granularity poisoning API
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B86D0A001C
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3xxb8rzc7pyegqafbgno8xg9wh9mpoqt
X-HE-Tag: 1796140811-368711
X-HE-Meta: U2FsdGVkX1+KJrGPyGzb/xm/o6TY5m9+3K5Qcmg80HhD5kuoo7e4hrJAhhRu4NzT9xDvBLRX3wme/4Bo2L6rvl0zALsDz1Bhy/1pr5tkeV+SlnqYdYw7PyvofV9tKPP+TmW1EK/RKLERNkZokmAeK+ld+ExtSr6ZzNNfCY5y3SkTmUdVvTOltsYq+2S2V9dbDlh5Va+BXzkbMQlJqHF3zxmNdtUZeKBhpKaBWl/jjjobK7+RzJ6H7yrXFYihljTBNPkilGSTr4IHQWNcjMT1LbwbZ3aPQe4lUI/YYtWmrVK9vix/IdU32/UnVjdmKtRqlpH/qo42d+dH2aXyhYCAP5sLGUyDLBWra5UiAsv3MzkDsBJGdFqRmyyyqEuo9aJrShEbVLqzOivnSYw4bS/kIqGBgqDeJ5khT8y0Ul17qus8h7KxuJGby01rGN6IsjE9DYIiDnNeuzP0VCfNz0Imj7t3MABu2IQ98BxMkP+L6FfwXIAu7x/HQfPapJAiA8/lzMZEL91CMovUpK3q8Uk9rAsU9QGVUTk5ljz/IIF6P2soaec7GreDHEnxR/2lrnOEzL78cGq2kRnXT4NT/Mh8I7nkR8LEOfr+PR1YuxUzkRVEY8kw77XkdMj0r3JuHLHLHMI1MWgGW531IfP+axIiulJbF4oZ4wMXHWLvfT4pGRt/eoTpAo/tdq03cGir2bLFyi0E111kpdPQjh2qIoZSrGjNcVr1MVQKBkpCeP8MWpLgA67ohyo/K719F+4E69RIV1usZkbpgm7bNjNuWVVPiMGuRxwFlXkuPgHPFnDcUT8bNODW78CEZ3I6P7wOBNtw0gUbooBd+ktfD6k8vb9P45C5supGmB/JUSm0Ct4nEfTaH+e89e10hr03fYbp2qa3eEvdqJtGNZyEqmNoOoptSo9BScVzwfc3+20K2s38Ywz2otcNmBkMsZermDdIUx9jUI3U327q+AAXX1DQcBZ
 BAP1VkAt
 TAu9L2hkRtTluWedtynfX0CwIRV6jL4nVkjRq+PE+Eqtj0zPq79toVRludcIS4JOjcicfIdyFom/1JOPxiiDDSJjHGvTFHVrgE0NKFB3InFTrXr+y3aSyL7AEEZF48xgog8f3ZmIJfauRAwP4lTB5wJKWyKYwD7NHHsKW1p1ERHs2G2XLpTNX2odf6s52//5zMxiSWpGrRSNNYUmbJH9E9BJxv8oTdqcLDUGMwRoOWqk1QSgIa9dLk8gLdeCmjRiDmD3QccsavbAGkwR62+9a0lnJk7ntqfaBr4TH5RbsA+TXxDaOzxHnrBJizja1WGy1B/M4LsI2+7LqbstlyXCBnOWiZ3tD+wm3NVjNoZWP6x+c+A438R6Ln7GrrqfyMEcNPDzoEUMT37NyN3ln5bWYtav1ncEF0zBa/flTd2jFP7HRC3VlAEDBJYvF7kRe1H02B5weu4dIx/RTo6CvnR/JL3rROE7Tgfr70QfZWOtP0a2qMfFWoxFamSSN8dg29uvi0AtwxbYOFUGDM4HG4kNY7cF/eCUFboTVzv0gy9bKiFPlg0KHIvRf13xVxsncES8u7FINisG718Omxa+Zue5Dsh1DOwnSgEuXEczK6iKawOUMqwOmrdg7yubFromytmwLZEfARTZVUCXp6norEB0z1BPAaNnsxsifv4DbMCPqLj2e1SR9Flx/pyy/olqGJN37rAgqjyx6XbEHhtXOTdi8OKvyEaj5w6K0tULRgTRQnWhcGfi6CA5E4/xtmoVuHu2x4kghp/35LErnGEzJW0glbo3qo7BhlTS9HaHsXXzWTuntWOJjAM01SkOQA+WnOuJ/7SO2GNzCRYfnrlZRAasPLsTXR5QVOXdotDxt/PpB2ssp1zznPM9djPvx2d2mcxhv1fRy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on mm-unstable at commit d2e5fd433042, with [1] cherry-picked)

This series aims to improve the performance of KASAN_HW_TAGS by taking
advantage of page-granularity tagging routines which arm64 must support
to service userspace MTE. It introduces the kasan_[un]poison_pages() API
analogous to the existing kasan_[un]poison() but which operates on page
aligned ranges, a common use-case in KASAN.

As *_pages() calls are backed by the pre-existing poisoning API when not
supported by the architecture (or outside of HW_TAGS), no functional
changes are expected outside of HW_TAGS+arm64 i.e. MTE.

For now, this series adds all of the necessary piping to enable KASAN to
use the MTE page tagging routines, but does not yet connect the two, as
the routines are being simultaneously introduce [2] and optimized [3] on
the arm64 side. A later commit will bridge this gap.

To motivate this change, here are the speedups I measure (see [3] for
methodology) when comparing tagging (and clearing) one warm page with
the optimized page tagging routines, compared to hw_set_mem_tag_range():

 (cache=3Dwarm)    kasan_poison*(init=3Dfalse)    kasan_poison*(init=3Dtrue=
)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[SoC:CPU]Model      DZP=3D0         DZP=3D1         DZP=3D0         DZP=3D1
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[G3:3]A510       1.17-1.22x      1.33x         1.14x          1.33x
[G4:3]A520         1.16x         1.58x         1.15x          1.40x
[G5:1]A520       1.12-1.15x    1.21-1.22x    1.08-1.13x     1.36-1.37x
[G3:7]A715       1.25-1.28x      4.17x       1.22-1.37x       4.17x
[G4:6]A720       1.29-1.37x      4.32x       1.36-1.57x       4.32x
[G5:4]A725       1.33-1.52x    4.27-4.31x    1.42-1.56x     4.26-4.30x
[G5:6]A725       1.42-1.57x    4.21-4.27x    1.43-1.49x     4.22-4.26x
[G6:1]C1-Pro     1.14-1.22x    3.63-3.93x    1.14-1.21x     3.79-3.95x
[G6:5]C1-Pro     1.21-1.24x    3.89-3.91x    1.13-1.20x     3.90-3.91x
[G3:8]X3         1.23-1.24x    4.20-4.25x    1.24-1.25x     4.20-4.22x
[G4:7]X4         1.26-1.30x      4.25x       1.36-1.37x       7.74x
[G5:7]X4         1.27-1.32x    4.23-4.25x    1.36-1.37x     7.73-7.74x
[G6:6]C1-Ultra   1.49-1.50x     26.66x       1.49-1.59x    26.65-26.66x
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

As the page function are out-of-line (a branch being likely negligible
when poisoning a page or more), this also has the added side-effect of
shrinking the callers. Using bloat-o-meter on defconfig + KASAN_HW_TAGS:

  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
         Function                        Clang 21          GCC 15
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  __kasan_poison_pages                 204->104 -49%    252->128  -49%
  __kasan_poison_slab                  304->208 -32%    348->196  -44%
  __kasan_mempool_poison_pages         368->264 -28%    432->336  -22%
  __kasan_mempool_poison_object        368->380  +3%    616->512  -17%
  unpoison_page_alloc                  332->280 -16%    416->280  -33%
  __kasan_unpoison_vmalloc             772->920 +19%    916->1016 +11%
  __kasan_unpoison_new_object                    +0%    156->172  +10%
  __kasan_mempool_unpoison_object              =3D +0%    680->688   +1%
  kasan_poison                           (inlined)              -
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

and unpoison_page_alloc gets inlined into __kasan_mempool_unpoison_pages
by Clang. The increase in *_vmalloc() is the result of the last commit
of this series, which adds a "fast path" for page-aligned allocations.

[1]: https://lore.kernel.org/linux-mm/20261201-fix-mempool-resample-v1-1-79=
bdf0278f68@google.com
[2]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com
[3]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-optim-v1-0-=
322b9e4096c7@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      kasan: rename kasan_[un]poison_pages() as hooks
      kasan: add page-granularity (un)poison helpers
      kasan: factor out __kasan_unpoison_vmalloc redzone
      kasan: unpoison vmalloc with page-granularity

 include/linux/kasan.h | 24 +++++++++++-----------
 mm/kasan/common.c     | 27 +++++++++++++------------
 mm/kasan/hw_tags.c    | 38 +++++++++++++++++++++++++---------
 mm/kasan/kasan.h      | 56 +++++++++++++++++++++++++++++++++++++++++++++++=
++++
 mm/page_alloc.c       |  6 +++---
 5 files changed, 113 insertions(+), 38 deletions(-)
---
base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
change-id: 20261127-kasan-poison-pages-cf4b85cb7046
prerequisite-change-id: 20261127-fix-mempool-resample-ea561bae66ef:v1
prerequisite-patch-id: 8a69d42122d2f974d453d4c71dca7859b4a41c7c

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>



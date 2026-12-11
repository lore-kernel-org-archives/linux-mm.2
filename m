Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC434606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HjGl5j4y
Received: by kanga.kvack.org (Postfix)
	id B5C596B05B6; Fri, 11 Dec 2026 10:25:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0D9F6B05B7; Fri, 11 Dec 2026 10:25:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AE716B05B8; Fri, 11 Dec 2026 10:25:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5EA786B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:25:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D643DA06FC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:25:41 +0000 (UTC)
X-FDA: 85532076882.08.7F3E296
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf05.hostedemail.com (Postfix) with ESMTP id CECA9100008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HjGl5j4y;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of glider@google.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797002739;
	b=HP4b/lx9pVrcCjLtlwl7uvsKGeSBlsngjC5ZQYdHJewj469PcPQcTu+VwN+2V1ax2Dqq+2
	Tngf72weuvSFKNIcR/2XevhjPYUGLkBpgTm4Q7B4VEQwj9cYqmSaGH2aAuQLQLqIY7NUH8
	N+QVUncsEz2KSLl7P3tAQqGOwZBNQIw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797002739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
	b=nf/PkPekJV8FDrOD02bBtD1haAFegAdfUdcXgnkJCppbFPrH1tjFO+a0WpxrRjb6UJYcnE
	SKDDHeV44PQ+wohHCNrM8CosZ9jp5YYII69zIdBkfnVX70yI70WnAoxkVLHwZFje8hUmtR
	F+RW9LbNpEeGG3TH4+u1tUu8e9bzu+o=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HjGl5j4y;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of glider@google.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1070332c88.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:25:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002739; cv=none;
        d=google.com; s=arc-20260327;
        b=QTGE349EKnS244ij3z0ziezp8K4Jk3RJF2kNpIZrUjyQfnjX/4grvxQx7DN/o1/6rq
         brMAZR75IHvev2vOKn0wuZWjF+dtCGOYRNlHkAg4TbiswXrkLyLKtv0dGCpny9I0DTfc
         F5i5xMnd6AF/KVjojEh5QgV7ALAMMCGfFPcHalHMdxaZFViC5tbq9xohkoZdPfMJr6ls
         FXYWislmMWmJnVIsA0WkUp2AnEj7JConm1rRrXyDvlT8ZzPvBX1jWHzVRREa9A0pFybQ
         6reLm3C6/H3Tl+uEDloKQ+Zsvpuk0Vjl7PYMCsWs0TKZrClJzo2R5EJy2heVZX+KPTMc
         DboA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        fh=mCpTBLCj6jSNpSiX/bN/KQ2FNiA5xXaKPSEP+eESE8w=;
        b=DKzrtu+pa9+Y/9qcEETobHF9Kga5dJ0fJSvztgNYF7Q0s4R2AHOKXSvJ8LvNwljKG+
         7TOYrFE/YY9rl8IBrvWwBHcfAGvl1BeY7oAnwZIuHBceFoQDnd8P/qLeWvE9ru+QoG/R
         GkTD01lhzQ+Eo+wN/A16jnPOsQttS7cYXOtgpcclT1YFsdFNfLq6th/Fj9Q9W6RnoGtm
         cE0Lkxoejv7epchTQwYv5YnggLO5LWBJHucvX8pvF8LNPYyJG6dsCUZnnZHb6RWA+mfH
         YbykGVIgxWIU72SBnTlPay7nrwsUXLIJLorxeojrwrt/vp8WGX99b9CG144QbL6vXpN+
         42FQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797002739; x=1797607539; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=HjGl5j4y52iSTkAFwiQDcdProCfAcY09zEboG7j/y0jqA35WcT5ugzokfJ+CiGe1Id
         B7u6xVHOar9pZTdbMyYM/ylMDfHbTXBYPBOaY7+7rPWW1GlqLalbOa6dR5YrmjoFIB2p
         3xaGFEgwhPyVULhCoc4MU5jpHWsRdYaFqFdVAPdWBVQZlKgpZWrUPsDKULgke3795QQU
         FQZWvwzhsvNAt7qsJampToNMGSnlkwCcWmbRMDhzy6mrH6NqAqhioBx7/4d+lWt2lbmG
         eVzQupsL608R+kdU39sYlYo0pW6ZrccE+Nb7sX4TTpzrrYA/N7Fxkzz/KG5nuf9MLwO2
         cAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002739; x=1797607539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=M86GAFTe+R5kEE6lObAxJbhmUIIPT9KvQuUSNoC9dlWzPV/f+0P1muLOFOc8TadG+3
         YzscNLWYiR/XGAHQodURfGuwVrQwVXTSAIZQnnx+BZGYKGK+rTeilDud7thnaJwZ5k+q
         MblnNm9tPVhP7DajHzF7oQrdUaEuJLixRPLwQdCmnT8wwfYGjoXaMAciKb7X/ijlF9QZ
         UC8MhaoIple7EdqR2wtTgRw11RyND90skSMsL9ddMTB+G+tcmIpJp+c91rO07EPk0iSJ
         vagPoy8Zf4LbhwqWG12TRFCr/wRcbWqIJUwJTL8jEwZE75+Yb7uuoqIOuG6yyzotmaD3
         DQpA==
X-Forwarded-Encrypted: i=1; AL+hErGmjS2Li7PIGNXb9ZkGJazv0mG/1QG7h8v0my/J/vsNgJvc4NR3i7effhQc6wFFXbsZzOFiGITnkA==@kvack.org
X-Gm-Message-State: APuU4Z91ON+wY1WEltSFa93Y0B2M+LYc0PDsZvaILTsTSLGlNUX+7xXZ
	ApmBJ3TI2fVunz5Kzi5p01CAc1dRgMw5BBnh+jhtI3IkUVgibKDH6HCdoHV/t0iNd1cleTIWRSI
	K9oVHzt1OEJaJNK4ReMesLLnEKkblu85cl3CWZmdd
X-Gm-Gg: AZFdTZf3g6a5WyeKEskfJ0XTORGLL+EG2+84Pgtm6daQPwvTX0VSrXL5y4z6pY+9yGE
	Vr7bJbRxwjysVCPaLon8M19TuWos2M5nWO0JcmJL81fKl6iDzAyZd5Y3Fw0RTKFvWXwhRkESLHs
	9J9FkRwl3WnrUtm7O5Zpy2msTx05MTbgQjLIayOw8Hs6s2/lVuaUXqwi5ii7BJblAMby+XrY3md
	aafhDhz6mVbHJ2xtf0E4z6kAiXRIzVHLAlbOFqZKuD0rLfuJ9f/NhQrKFGujdtYSxFUcOckBL3K
	s3+0JhP1HAddnluhFDVCkXrk1U4Jq+oNBYZSK/ZdxvScBQYnyaLo8LaiCM9exjQ7Y2O7IWvd/Ju
	VG0Yj4gAot7HnbVudqHxlkzYx3ELzMPZq8ABhUruZgAi82HgDDurSvgewCgEj/Svy66A7aY9wWm
	u9pSnxujw8nGUs
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id
 a92af1059eb24-1b614e7e302mr2212167c88.6.1797002737816; Fri, 11 Dec 2026
 07:25:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:25:00 +0100
X-Gm-Features: Aa3M54oXBOBV4WP_8gbKD2eM8GeO7D2k5DVxcSNaJpFjNmjP9qVGtdNKGM1Uosc
Message-ID: <CAG_fn=V94+4RdrwOp5TzsLyd__0XVdwXHvaHkeVLq0QQLZ2t8g@mail.gmail.com>
Subject: Re: [PATCH v3 0/7] KMSAN: Move per-page metadata out of struct page
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: r9kr5htfokdmmrssbypdye1fyt1au18g
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CECA9100008
X-HE-Tag: 1797002739-504198
X-HE-Meta: U2FsdGVkX1/IxQZp10lZYN9Flzw4JHTNo8fEx/Y29f12GJsyYxDyqxAVsvJNTD8uOypvcU5Uoy8wDVHVX+mUKYps1LiDwmvVgG3wlRZUtMvkvpjNuqamKP8EhxPFH7RDy6B9AUHySTVph7iVEo5PfytgDNCVSKf4upU3IXtLzYdoVTIIprpORkjnu1Lv5M3Sc3pFgDD7n/oO1+U8zGjXfJUyNC6IDStAjIc4V+R4Lqd/c0xjUU1Q8+Mq57IJelmk9goeJ0+kDWWWuM8H7/oMkdE4eMOfUOa2qxePqJH+G/J7dQcyAubI02VSJ69GrlizbbJKIT9dRXxGrskeIjisDYWfbAqXl1KNNlOfuMVEiVSNsr7eMDjvjF4ge5/l9R1SnIPYbA47IkkhqCWfycIZM9IqIjtjhEXSbj7u7UWVH5b0HaPhREVu/YmwXFjwoVHiK/8ycINwqyf3yIlxfpgGxhhgV+WrVrvxW374Kzz8+qFqJ1roNNwn/6q3YP70Aco8QIq+efcn1idx6oqOBFUTwKt9nmd0Zt7p5BIWoxGbcxcQDTQt9NFTpvPcC567S8tU90zlof6jUvozBsDiHXuXzXeGU6+lgR/glleRqSxd1Qy4lVO7BzNpmBWooKGwVPhRaSs6BanPBGu26ty+N5woOYSd8+Js9GYOyenivQwga0ccHGJhIqRjiashdE13eVdyJtMeKVTz6Ix5EgaNc6TWE83bV1H9mfRotU8djlILjYo5tUL0DqRoVONQOfddFRguz/emHglowduQW/PM04XIlI03gnSHYNyWSU5OGjNntwERLMAzijjwoLdc6NU7o+cW22aEFSoLq2EyXuEGUCvDL6aKUjN/O9O+0IpdV5WTMiHAQ+Yk3EpdsPi8ErP6mJHq+CweRk8T82AiJGctqunjio2a/btaY4r3sqPC+IlNZlyBpyeniWjbvatDHwSBCja5bfMDVm/DiqEk9WEWyd7
 gQe7kY/W
 J9ErU2Qzj5yo1SrVjrxRli/CkPc3xuB6k2e+3UGBYfKJUqhRni9117Srmc8RjDopakcLfx0lMfmcdUJV1KmpJ1jh5nRZhegzbjTuZSQcPf6D2KpcvrtVO9AjdoqMkgS1/csuKSrJ1XDBLFZFiMR1mN1q56XthraufNUYayFwMrQev9kyVmos+DpLdfs1WWqx18bAH2s5XIhEbgV/OWmvGH1/I7A2jlCvk02vMLSdTRhYvuFRA0YYsezOerbImjcb12nQewHN/b7vOky/wiKXXF0hCYWelBFVJlNtIjlnWs/3RAKEsETbe88494DFqe3AtBEsXmhppUsNhj9M2GFUuv9zH8MJD+eQ3cnD8INFq0NdzxgmbtmtgRdUrRonk2PZ9Owi8VkR4M0sDzHoEyBu6I2JILQjJVGS3HEFvz/rbBUXD3Fs4pXlFHgiD7clrqywovwoooZAqnfJpM1eGqsKmfoKWo047Ksq7qvk8dt9pjmTuUO8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 7:59=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> This series fixes a KMSAN metadata-loss bug triggered when boot-time
> gigantic HugeTLB pages reinitialize their page descriptors after
> kmsan_init_shadow(). KMSAN currently stores each page's shadow and
> origin pointers in struct page, so the later initialization drops the
> metadata mappings and leaves their backing pages unreachable.
>
> Preserving the pointers around the HugeTLB initialization would add
> KMSAN-specific state handling to the memmap path. Moving
> kmsan_init_shadow() later is not viable either, because it allocates
> metadata from memblock while gigantic page descriptors are initialized
> after memblock teardown.
>
> Move the metadata pointers to page_ext instead. page_ext storage is
> independent of struct page contents and is made available before
> kmsan_init_shadow(), so later page-descriptor initialization cannot
> erase the mappings.
>
> The series first decouples KMSAN metadata access from its storage, then
> makes page_ext safe and available during early boot, and finally moves
> the metadata pointers. The move also shrinks struct page from 80 to 64
> bytes on x86-64 KMSAN builds, allowing HugeTLB Vmemmap Optimization to
> be used with KMSAN.

FWIW, I asked my friendly LLM to run a quick set of in-kernel and
userspace microbenchmarks under QEMU/KVM (4 vCPUs, 8 GiB RAM, KMSAN
enabled, median of 5 runs, lower is faster) to check whether moving
metadata to page_ext slows KMSAN down:

Workload          base      after 1/7   after 7/7   7/7 vs 1/7   7/7 vs bas=
e
direct_seq        664.5 ms   579.6 ms    616.8 ms      +6.4%        -7.2%
direct_rand      1021.5 ms   935.5 ms    893.7 ms      -4.5%       -12.5%
kmalloc           435.9 ms   346.3 ms    375.2 ms      +8.4%       -13.9%
alloc_free       6738.8 ms  5511.6 ms   5710.0 ms      +3.6%       -15.3%
mmap_fault       1133.2 ms   952.1 ms    985.4 ms      +3.5%       -13.0%
pipe              178.6 ms   159.0 ms    163.6 ms      +2.9%        -8.4%
stat             8679.6 ms  7094.5 ms   7363.7 ms      +3.8%       -15.2%
fork              967.6 ms   836.5 ms    899.2 ms      +7.5%        -7.1%

(direct_seq: 16 MiB sequential x100; direct_rand: 64 MiB random, 2M ops;
kmalloc: 4096x256 B x250; alloc_free: 100k order-0 alloc/free;
mmap_fault: 64 MiB anon mmap+fault+munmap; pipe: 8192x4 KiB write+read;
stat: 50k stat("/proc/self/stat"); fork: 200x fork+waitpid.)

Moving to page_ext adds 3-8% on most workloads (and is 4.5% faster on
scattered 64 MiB random accesses, likely due to better cacheline density of
16-byte page_ext entries vs 80-byte struct page), while patch 1/7's single
lookup speeds things up by 8-21%, so the full series is a net 7-15% win.

Overall the series looks good; once the kmemleak and HVO issues in
patches 5/7 and 7/7 are addressed I am happy to ack it.


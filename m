Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FFF2606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0dIIPXk
Received: by kanga.kvack.org (Postfix)
	id C3AC46B05E8; Wed,  2 Dec 2026 06:43:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C12626B061A; Wed,  2 Dec 2026 06:43:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B01676B061E; Wed,  2 Dec 2026 06:43:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4EC4F6B05E8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:43:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D8A90402B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:43:36 +0000 (UTC)
X-FDA: 85498858032.01.6C968CC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id E94622000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:43:34 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g0dIIPXk;
	spf=pass (imf03.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211815;
	b=O0AIuto607WrFx0NFltnRLDgX+vkkR8r4Bo6VmdzQjeSCFcNm1jzP1PUDCaole1A8oDeh5
	bVYQZ6VQAidR0CLo5YI5cb49N2AzcWe1FPEWbORZ/eQdRtF9MXBrbcG9v8bhre8nuNoOs+
	9nrKdCD4s5kMG1szAuzB/hSATCjPcEM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nagims29h4nAcRCNzr0LCPSdTWPDggFCPraL+La+GiA=;
	b=RzD294gBDlTyqfxbavcBPcBX/9Roqk8aMAfkb0W8KOXMhFV7q/AhTb5AzFKUT37Wh7X3R1
	Xbke5g9fxvGArzLrVVAa4zlUhLsD/zZdMBR8aAjKWEkqrPMFL/84MM6dIHx7oN5FSA3q3d
	Z2SYxIYAf8DBhqXsbaHG9qwC/FnD1mc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g0dIIPXk;
	spf=pass (imf03.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E00844F73
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:43:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00A581F000C1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211814;
	bh=Nagims29h4nAcRCNzr0LCPSdTWPDggFCPraL+La+GiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g0dIIPXkwLhJfK20nhuE7BaRW3zeFm0aP3+mOH6zSjv7DgWCf6vAihGRMezrINolf
	 M3QxEr5kPk3CFhPtrDZCKrq81YIsqfEZ2LWp8F8kJ50QufzjCYxJFfi/djMJ9Huzc+
	 H4bGQ8yG+b3T68+gKbZTz0/MzfRhvB9t8NMxKDvyJRNUMzL0CkwJ9ejhEh6KHpY2/m
	 R+dMuaM/Lusc6wPMB5BffaqujvmKFW9TObWM+y/yoOKkDMFBflRIL2pLP9nES4MuEW
	 ghGAppLmY+jB73WkLE2lGMuI5jXINIF1LCNG2c1L/2fvyJJBMs8CD8LZltJjbOSM0x
	 wBTZgNNQCeDRw==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949680e6d83so1201184585a.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 03:43:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFowkVJ0ttR5+OG0keA/V8pfPdF8MaYPqOIcMyQcAdLP60gFmlmDdQWj6fmGCzu5lKR9Yn3J1uS3Q==@kvack.org
X-Gm-Message-State: APuU4Z8ownCGycpsxzQTWjjN/OE9WEDHm/UHVshM1TuxyiEs1W9l8rvz
	4G67ZBU40USg1qnMFQTnFhc3e9ucR06gyQNF2D64QktfVnXK0lIpom39zsYci2+ytX2ZGnUezUI
	ZcsYKosPcAQoOQdF5MqFEXgeXRPPaSbw=
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id
 af79cd13be357-949baa151a2mr7850242585a.64.1796211813113; Wed, 02 Dec 2026
 03:43:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 19:43:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wK_1_pGm4zvYdjdeEBODWXhh_5qBZaPhrhQ_rfKZCOLg@mail.gmail.com>
X-Gm-Features: Aa3M54o6vCWVVrYfsG9uTpE5r5haNavKKUJmr64OeEiIUJR_fWbVbSAIu3nYYRg
Message-ID: <CAGsJ_4wK_1_pGm4zvYdjdeEBODWXhh_5qBZaPhrhQ_rfKZCOLg@mail.gmail.com>
Subject: Re: [PATCH v2 05/11] fs/coredump: convert vma_dump_size() to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E94622000B
X-Stat-Signature: fnhakaipfq6yu11z1dgpt54ctxphgq8q
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796211814-677921
X-HE-Meta: U2FsdGVkX198vSo4EONlNDkWCR+xoq5xiV0WgNr3lFv8s40HQNypG55jBjjfpLX3JsaEcDDIUbSSap79PVZ5bnyoCfGFb+S0yz0KIOO1bdoHk4EagMwHJWz9QzHIqMhLaFAjrv5S8vlPP3gEHJSpgHlG/QTtxz8mgW/iklFrYZ5G+gOtMesVxOU1tQmV+C9sH2ze5jdotl/mnaNKjC7j02S7/3g/mGliV9I7Cj80JmkNV+ZGcs6DL27zEbxdj38Ra9YnswSVwQf4VEyf3LUTU7xrjxEAy6vfdKtunCRJozkQ6PL4q0/PGBSj7t+nNWyRsvDf6v/Sdgssk5H/FqUAvwNAYJqAuLIrHXc1EtTrIxYw8jRsa3hX+1nCwo1mnUfVdUvAs7DJt0d1VuWBH2/u1NiB5ziHv5EHQrbFLePs1I8ajgVcJLKDo8fPFOxLtNA1fk/9cRj0WOGhTtEGJU3bZFmdx7smvCH8GvIp9aLSr6CderhNQux/x2TpzEOgLrnBTi3sTpAt7A+56rO/P6M1eAReKOGB2NT7IdQ8tE8c6zGUu8qCrfotoAjyQ+24MxdA/gCqxAsqv5KHoVDZ70WwTg3rmV9pMelikL4dtHrtbYqzlYgGBo7HQxiRK8qGwOW9GHZmPKlYovIuvJBy+dsXkY7qqbH2pgwuEGOVw2c7gIkVNWZ3t22cCWmcFFjXZvY3xIo85x3ICSy5YvQi8AKDEX/kSjBfpv35dnKs+GYOEfB0phvbIA4SSg88qjshZBWLs/l3Nf8MEJ1OnDQAKLe8PsuHSCWJGmSCZiHpwnWcbE65n4y6WgoMXnHQWR3wtxq9JOSkBcGCETyP/tLQ5HfwxpTHK7V07DTsj5oXtTyQlnW0NgTDel9wcNCJ3NPeJF35KKw5//rSba7rLpGWW1kGmWa45jVLZI55v+FL/pI4awJmZDCVspJVm+Xcv/GehcwX9aF6HSjs1lJI+8cB+HY
 Xl7yEzlf
 FQeKXoGo64MMa5lN3ovAyrjjVMgbPp3Kk5ESb1LbseFUTqNXH2GRYhPzEv5DOI2Ks0fzzudmVUT8OqtYhIZOc1VyXYzhZ8cMuoh4dnzUcc+Eb+z18PO4ErTW8GlQBj4vDGwCNZT1hq5oliiFeDC6CZrqY7HbkevMLH30Jpfbu8RxNV72q9WAx/ZkvAnMDZgWmLWdl+X99QW6iTkM00q6+oY46IAkxz0GA2V9rtMBWmfa4lhiHmc15ubmjnOOt39rwEfHJgXVkHh52fFzIvMJhSSxzfLdMuiU2agYlAeoejp756ofykTQHpA1BAU3w8qFdvuWwgXxufBwYVe84lRtJh8iLFyUVSkDDD1MMcGz8rFwt8pFPyvZPX79nLn+lEvCBkTTCceNVsI4pnoLAICiN3VVXAi9W4RnAT5M5gyCNignVbijM/ykMbI9VDNPO+fW6Mo+m+AAw1NE/JtZ9BdgoRk2Om644dwWqsEgjxd8+2ImTwUypKc3m997Ijmn4V6upIBZs0Y9208mQEafaCIjvad8c4mKpKXzRyGQJ3e59lM/TY3ZRPxdieOoQ5B2cVUKhmJNLJtJAMwIc7GQtTWtSiS4ksjhuZpBX8ZjwvV/vnPZIUig35qnVZcrIudkcXqGq24mt5IxalQ2FP6BVjCWQ0/DcUA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 1:10=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values when
> determining how much of a VMA to dump.
>
> The flags copied into struct core_vma_metadata remain legacy flags as the=
y
> are consumed by the binfmt handlers.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  fs/coredump.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)

Reviewed-by: Barry Song <baohua@kernel.org>


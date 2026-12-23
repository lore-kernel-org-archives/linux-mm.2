Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 225E1606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 09:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMiuYImh
Received: by kanga.kvack.org (Postfix)
	id 7049B6B00EF; Wed, 23 Dec 2026 04:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B52F6B05B0; Wed, 23 Dec 2026 04:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CA906B05B2; Wed, 23 Dec 2026 04:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 37D616B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:44:13 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 03A9D120647
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:44:10 +0000 (UTC)
X-FDA: 85574761902.08.5EA91F8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 0A034140015
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:44:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NMiuYImh;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798019049;
	b=A8atNJtdQfFY8RlHfXYrpHKv9wnQeYnSU3SrjiGrreVzOzWqZigWxAV95e5LF0mhwNyFF2
	NsbewbJoSJNgbQ42KIxtDGMQ46aDmz6ZeLHNgWoNRLLCJ657tjnlwJ1ouRf20mnV6zmuRO
	ljS5hOJd5UGlRY/hb0zukQTw0EMixPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798019049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x2Z/8snw51iqYJsoUnG6Lf//e6OUt0XF3C6p4DeAQ7o=;
	b=JGZBHlKWC7f3JP8IgT1poCJnzIqtoqwDJJ66IevwxzbqBiOot8xJXm7GqKhpfbu2TTc0C+
	zTVnFhdqmYTKP+Nx0J7qfHhroJ3cjP/k5sSSHR05zfzZXomVjyR3eh/mbgpd5GQzAd50ji
	WUIIv6CeJ/f719XNd998Ry9R4BbPy+o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NMiuYImh;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E1BB43AA8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:44:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F9A1F000DD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019048;
	bh=x2Z/8snw51iqYJsoUnG6Lf//e6OUt0XF3C6p4DeAQ7o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NMiuYImhBeTs54HQ+6RaF9qIMDnjK8d+QFM2XBGunIJ9XRfp4O/Cw3gVGsgI2foo2
	 DoCsrRmXM0tGDHiqVV9L92A9RunrOo4yaaOC2yBIC6smz+r6IQKNBVTLpxbTsw8vHg
	 fe2ohb2nbc/o+KHZvHhpzCGKLiYg9E+RNivO6I23KDv37gGLtacrtc+T/XJ6QQVcyu
	 l3BGNQI80qeLSIy+9T7hl5kO8bI8qJx9vS5oFcPZotqa++Z0oZ3AHiz+HenKY2HdWh
	 LTfT3Xs1EUqtv2U39QcgrndSrSZ7P4UZBzHoyYmsF+VC7+GYph/9Z7fhuunglqrWc7
	 v6Evhrp7nK+Lg==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95157d59e0cso176896885a.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:44:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcOX5Q4k3Asmfm1TlZaJ0m50tLzDK+pV/0uRiW4NLmGLU7kkkHazxc0gK1ws9VU68ODlZ8ulkcCQ==@kvack.org
X-Gm-Message-State: AB4q+uGGlU2Dbciv6V/wgz2rSqwHWv1vjhxw5Ceg8K74nv+wZP/QEnCr
	1yTUY+A0oTYgccIuUtikOyoNYMYijamCJ1RdZ79y/EzQP9vp7A3QFLwiMcDis3xODIhrkwJg3Dz
	/NvayxwTQIyktBCAhNZmb7RF/6e03nlI=
X-Received: by 2002:a05:620a:410f:b0:94a:cd97:52d4 with SMTP id
 af79cd13be357-9562b2686afmr838708285a.20.1798019047380; Wed, 23 Dec 2026
 01:44:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223085442.2106710-1-ruanjinjie@huawei.com> <20261223085442.2106710-3-ruanjinjie@huawei.com>
In-Reply-To: <20261223085442.2106710-3-ruanjinjie@huawei.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 17:43:56 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
X-Gm-Features: Aa3M54ow7nSyr4Wu1krUc5M_W4pvO-ZG27Ep9mWIVewdbP55JT1g4bw5ZerKGXk
Message-ID: <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to mm/lru_gen.c
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: akpm@linux-foundation.org, hannes@cmpxchg.org, mhocko@kernel.org, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, kasong@tencent.com, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0A034140015
X-Rspam-User:
X-Stat-Signature: kmugeznqipag8686hdbog1affbbgum7i
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798019048-233451
X-HE-Meta: U2FsdGVkX1+8pJ6ZH+u+m96eN864Cc6ZWyPXu8F1TZ8kkfW4Jtfx7K05TJX615HWG80iUbpHjbnn200muUojrMSjLhoirmg8DJq9lY2s5VuYNts9hLFgWlEnX1QxVhvx4P+WcoxqVMpLzh30G6UaiiBH/eHkII8HSCCmmqoFY/93wafuCm43UDpKqECHDU5KWNfZmzLFhc22qjCzOffNeD1R1XbzEvetPCyhnQoIYvpovSYTYgv4vWil/siDfAvaEmEdGBcJzoCjbZDDqWPeOlGHNa8aihbnfoeX3067BuiutiIN6+XRjUj5ur8l3l4cTiXySE0gh9QTOgFuBj7DLQEmBzvNkoBjhRtCDlAbocSd1k62jAZQDrF9HZBdBSH8vhxSNQ4P8l0MMFRVnkXth6PhjAN9/u5iBaUi7CAHtocZ7J6Ymk+7LHcnTdajYbeZWSCCMhCEeYOwEhVddd3/XSDnKv3Efj6rMHK/N6Ybr2KRlvxdWbgJQCqhwXT5SkpWDaOJicj8RilHKoL3MldwGIa/Rvm6MW8FkJ8kTXodhr3aDO+loRFc3DnCbbQLoavLgXwb6PpJIWNjLnGRsTdkIhDeEqmxYSqls2Ak+izuPao9/DMYy2oIWl+LjE3/pR1Klrq+PxfiPJCHHNLRZl9e9ITsNQz7/yy97e+WZS31oCFzi3+BwyuTZ0Dw/zkOn7D3bqMm5KJKT4MZfp3kqVlnrrXvREsT6xJnaoBjzji7Og+JlJj60A0Pxn/8w/MpyTqsVaXLeYp38/mTu8zU/Y+kUyRK3tg/8IkVzMJBLVYzkfDLRMMf4F3YBZau65W5ra7D2bei5QIDwR6PAcIvOdXqnTfqIyLV+sTGpIsKizo7TPp2ObWKqjFBzgxO/fQ8regXXa1Sl6AJnHTSEvzbhbh4TP937Q3rkG32pa0KoHm2n2iwTmAurtYC10k1O7UArVk8b/RPfcd5vrKEjzJMu+F
 C89NIEaX
 TJLvWPtmMhCyRycXfZBVbdsg/k6AFjG3ZM4x4xrIacZecJbHwVeIpR8T5BbyloqJapCbYfcgqTPMm8gS5euosHoopYqXYDs7PDuwAP+mfRryzcd1TLHsn3t6ks8cV1vd5c3Ep898a4pw65jY/PyPGnbqb3GL53/qmCX3tnGqZwVBALu+lfS9aQE6dvsTJEdQlw7DMRffM+tnJSG6mvP5rfiOKeCUMWEpvZgaVbSp85VbYOkQRXPZmxnYVN2xQhsjCJj4lhDwR+Fix2UbxPrNpro9RJK8luO4GWBQCLOjZWXo0cH6t273ul3vdFZf2XJNzMo/Rf5FcNZAqfmoI1XVJCIcTtx8elkN9ezSyW/o5E7yCqD+N7zRM6NqqWh4BhoodGGnaHgCd++D7g/gvnr1rWu/xBhoPGk03TBnmc1wZagRhq+XgGztr3OtZVlQ4TFOQ9dwoV82bCUDCX/JUX4J1JfU2GhBJydAWkDXLOEHP9t1CuSOjlXemvcalgkYPEKM9mcwXu7cCJ4SdTwX7Iyl9JokfRGxIImdSMCMIJa9pERzieUHyyRiHxCEg6K0aY0KZiRn/OCIb4va5a4I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 4:54=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:

[...]
> --- /dev/null
> +++ b/mm/lru_gen.c
> @@ -0,0 +1,3818 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Multi-gen LRU (MGLRU) implementation.
> + */
> +
> +#include <linux/mm.h>
> +#include <linux/sched/mm.h>
> +#include <linux/module.h>
> +#include <linux/gfp.h>
> +#include <linux/kernel_stat.h>
> +#include <linux/swap.h>
> +#include <linux/pagemap.h>
> +#include <linux/init.h>
> +#include <linux/highmem.h>
> +#include <linux/vmpressure.h>
> +#include <linux/vmstat.h>
> +#include <linux/file.h>
> +#include <linux/writeback.h>
> +#include <linux/blk_plug.h>
> +#include <linux/buffer_head.h>
> +#include <linux/mm_inline.h>
> +#include <linux/backing-dev.h>
> +#include <linux/rmap.h>
> +#include <linux/topology.h>
> +#include <linux/cpu.h>
> +#include <linux/cpuset.h>
> +#include <linux/compaction.h>
> +#include <linux/notifier.h>
> +#include <linux/delay.h>
> +#include <linux/kthread.h>
> +#include <linux/freezer.h>
> +#include <linux/memcontrol.h>
> +#include <linux/migrate.h>
> +#include <linux/delayacct.h>
> +#include <linux/sysctl.h>
> +#include <linux/memory-tiers.h>
> +#include <linux/oom.h>
> +#include <linux/folio_batch.h>
> +#include <linux/prefetch.h>
> +#include <linux/printk.h>
> +#include <linux/dax.h>
> +#include <linux/psi.h>
> +#include <linux/pagewalk.h>
> +#include <linux/shmem_fs.h>
> +#include <linux/ctype.h>
> +#include <linux/debugfs.h>
> +#include <linux/khugepaged.h>
> +#include <linux/rculist_nulls.h>
> +#include <linux/random.h>
> +#include <linux/mmu_notifier.h>
> +#include <linux/parser.h>
> +#include <linux/swap_ops.h>
> +
> +#include <asm/tlbflush.h>
> +#include <asm/div64.h>
> +
> +#include <linux/swapops.h>
> +#include <linux/sched/sysctl.h>
> +
> +#include "internal.h"
> +#include "memory-failure.h"
> +#include "page_alloc.h"
> +#include "swap.h"
> +#include "vmscan.h"
> +#include "trace_vmscan.h"

It looks like the entire list of includes has simply been copied from
vmscan.c. Do we really need all of them in lru_gen.c?

Could you please clean up the unnecessary includes in both
lru_gen.c and vmscan.c as part of the split?

Thanks,
Barry


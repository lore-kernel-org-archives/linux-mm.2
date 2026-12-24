Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C26B4606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 02:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lx6xfkSC
Received: by kanga.kvack.org (Postfix)
	id 333A16B05B2; Wed, 23 Dec 2026 21:30:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30A966B05B3; Wed, 23 Dec 2026 21:30:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 221466B05B4; Wed, 23 Dec 2026 21:30:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D0FEF6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:30:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 13B80140A3B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:30:54 +0000 (UTC)
X-FDA: 85577298828.20.818488D
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf04.hostedemail.com (Postfix) with ESMTP id 1A8E540010
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:30:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Lx6xfkSC;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798079452;
	b=6H+q2oZWlXUo2QEnLWurtihffobxyt4sOMRXQfXP+FgwN++dQ7Z+EDBy8eEkNYT+1Ua7J9
	v1Yo7cfesd9iPln/fugugLfwd0JErSk+Om0BlNy9x3zyGpQ2YWGPjlMXoK8X67q+o79OKD
	mcmdkIixessg48uU+24LrONtK1wBxyE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798079452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X1VhND56Ze7f8zvtXtQfdD4PHMNvlsjbXrRmjj0ZJe8=;
	b=UQ0iA7KzSa8US1TIJpAvvyjlOkUI/q/JztLVOadtH1+QNJhTKSGXF5lT1QF+RDYExty7+e
	L3CtQTa5VJIwLPrgGuHXvwxnMVoJTPwYQEoqqpSzQEf7r1pZ9hMQC62PA5iL43HxJl+YE5
	5xj7RMZ4S/kwYuXt0fnFopkXGRd+0Gw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=Lx6xfkSC;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=X1VhND56Ze7f8zvtXtQfdD4PHMNvlsjbXrRmjj0ZJe8=;
	b=Lx6xfkSCNLrr7Jfd6YqhG68iRl7EAULcfkGBjtjfOIoFGQ9zVPF/GRX+RyXiH4cpS6emDdEpE
	5TRWh2qgtznu+lRp16ck1711cyjjYOK7FV76/hp4b2IJ9DvRiXFGK7pGv751LSfsTW2Cm+QKTwC
	m3Z+1649a5Ab1ZdC2ZoGno0=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvt904Dyvz1K97w;
	Thu, 24 Dec 2026 10:29:08 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id AB71240586;
	Thu, 24 Dec 2026 10:30:45 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 10:30:45 +0800
Message-ID: <8ade52e7-b045-492d-8653-c9d162a71013@huawei.com>
Date: Thu, 24 Dec 2026 10:30:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
To: Barry Song <baohua@kernel.org>
CC: <akpm@linux-foundation.org>, <hannes@cmpxchg.org>, <mhocko@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <kasong@tencent.com>,
	<axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
 <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1A8E540010
X-Stat-Signature: fzwdq66w4yaweop9wpczoswgehga5odz
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798079450-512704
X-HE-Meta: U2FsdGVkX1/hJleBX2srlXD/ZWblcJ9fyPe4USzu7M7vtaWXeKv7eh7eTl+f3B+pwA/t1KXEPtVIAOMfbmwrr3/FYZ4DvhWHNnZXAooq05bFtj3kmcpuKP7OU0Ehs0kaF/2t8jaMGTbf0ElqGSkXRiM9VkgqgXJC29NyeCD39bCt1LMiWfxQRfSJfcgCWJPqCVQZ7EJWYVY1vURyqFu/kIlZFYW5zhhIc1JCyEiGem8TVakGFqUs4rLvQmLUd5wPHCUslBwF+IMwgTrS/mIn9fDd5wCbsl2KYmvH37eRUIA2FR71P9STCQx7ojm5nwcRWgw2AoFMPvvyDnXh3AkLPXRN/3+8vQCfeaJusxeQebXKP9ptrlFA6dOLYU6yt1oL8s2cZiAKIAPwOdkMgddmiCIJFIisYZ6+2iTpAkN6cO/BfQN9tPfO+UpgmtI+iuSHd9Dy2EskYBmR8XkAYfvEmEscLVb5K7SWjAmdGF7XHL4UHuZB2IYlupEMqBMxiz454GiF/Uldz9K6Pt9V8/XEsOj3bxvsVep71h+f0E8ePl0hwncn/9ncIFpalTBCJkNIL8lTKv5zBt1UDb8ImBx7YHnlBDNIdsyBIV9acMpshLPfQJSzYnuCm6NxaxSNK5a0kJOpM2lDdClglWhKsacdCelHp363/Q7GyP+Mk9UjpMvPA0JTeL9OL+V1fQq/fho9LgyYUdGPhzfMMuaIeYoDTVidlIH8ekmXvcP3CwUAyM+h0wMchZNtx9aXOWiLIOPecetQ7U/+KQqh/c3TxzMIA99ZKuQfJtDEZ2uIDPg76m3w6ObYI1ENx2/Z62ZoEbvmSUxoEuWKx4tSXhtcDFeIEvwAtOjId3o1lnBd2wJ21eGu6T+G4IkoH6N5CgFztV+nyUSoMsVkpCorALDCBKihnrcB7zmQj9uBoXZ3turPWdKUBCckCxawkfaTgOktWWHeVFqC/f+5YN4x2m51tNF
 F3kbHZW4
 0MYI47weq+k+/h2Zwo/eBRyvGdec0hNO+FVyDlDAIGvftw6YbYxC7bR2JV29jqahVURQjPWyE6Js+cPu/nze6z3hov60xDPy3rlKGi6oJbQJHehEsRglZtXW0CuuqAQB96wWumi11q0vbusjIQutHwq7WV67HZiJuckPdqCOrZ7R4Vt/t6aQJE+somSrWPuoywZrhP31iQyaA8M9xtAO9U9XQhdMz8p93afhF0UvjVJJI7XQ8jKRwrMuMK7bfSxIeA2aPUGUnzscGsboLhRZoNWGZI7kvb+B1Swto44QpoUl6P+nGc2AT+Sa5qzo3gkI8CL1Sb464kwVFYrcuh5AciLnMPAMoLc4f1W8gL4VyWkN1Qp9hCXMBshyfLWLpliRViKurlo9Egukti+ubBO7f0B4ijkPP7oHmU3UqRWWy5kcCCkyL5NYT6jls3/Bqypo+siOsEk1qxKHCNUUQiY70mQ/yYTTiLVyDO4SNr2xT68IYEI+FfLT+W/Gxt0Ex5ai8M/M78SbxKc0gFzTMtA/jRP7W0imv5wOBKPphXQbtM//N3QuGsk42CqpJKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry Song,

在 2026/12/23 17:43, Barry Song 写道:
> On Wed, Dec 23, 2026 at 4:54 PM Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
> [...]
>> --- /dev/null
>> +++ b/mm/lru_gen.c
>> @@ -0,0 +1,3818 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Multi-gen LRU (MGLRU) implementation.
>> + */
>> +
>> +#include <linux/mm.h>
>> +#include <linux/sched/mm.h>
>> +#include <linux/module.h>
>> +#include <linux/gfp.h>
>> +#include <linux/kernel_stat.h>
>> +#include <linux/swap.h>
>> +#include <linux/pagemap.h>
>> +#include <linux/init.h>
>> +#include <linux/highmem.h>
>> +#include <linux/vmpressure.h>
>> +#include <linux/vmstat.h>
>> +#include <linux/file.h>
>> +#include <linux/writeback.h>
>> +#include <linux/blk_plug.h>
>> +#include <linux/buffer_head.h>
>> +#include <linux/mm_inline.h>
>> +#include <linux/backing-dev.h>
>> +#include <linux/rmap.h>
>> +#include <linux/topology.h>
>> +#include <linux/cpu.h>
>> +#include <linux/cpuset.h>
>> +#include <linux/compaction.h>
>> +#include <linux/notifier.h>
>> +#include <linux/delay.h>
>> +#include <linux/kthread.h>
>> +#include <linux/freezer.h>
>> +#include <linux/memcontrol.h>
>> +#include <linux/migrate.h>
>> +#include <linux/delayacct.h>
>> +#include <linux/sysctl.h>
>> +#include <linux/memory-tiers.h>
>> +#include <linux/oom.h>
>> +#include <linux/folio_batch.h>
>> +#include <linux/prefetch.h>
>> +#include <linux/printk.h>
>> +#include <linux/dax.h>
>> +#include <linux/psi.h>
>> +#include <linux/pagewalk.h>
>> +#include <linux/shmem_fs.h>
>> +#include <linux/ctype.h>
>> +#include <linux/debugfs.h>
>> +#include <linux/khugepaged.h>
>> +#include <linux/rculist_nulls.h>
>> +#include <linux/random.h>
>> +#include <linux/mmu_notifier.h>
>> +#include <linux/parser.h>
>> +#include <linux/swap_ops.h>
>> +
>> +#include <asm/tlbflush.h>
>> +#include <asm/div64.h>
>> +
>> +#include <linux/swapops.h>
>> +#include <linux/sched/sysctl.h>
>> +
>> +#include "internal.h"
>> +#include "memory-failure.h"
>> +#include "page_alloc.h"
>> +#include "swap.h"
>> +#include "vmscan.h"
>> +#include "trace_vmscan.h"
> 
> It looks like the entire list of includes has simply been copied from
> vmscan.c. Do we really need all of them in lru_gen.c?

I don't think so.

> 
> Could you please clean up the unnecessary includes in both
> lru_gen.c and vmscan.c as part of the split?

I'm fine to do the header clean up.

Thanks,
Jinjie

> 
> Thanks,
> Barry



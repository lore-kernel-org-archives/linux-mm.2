Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC77F606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 00:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uuyZhaz7
Received: by kanga.kvack.org (Postfix)
	id 32D446B00EF; Mon, 30 Nov 2026 19:05:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B7406B05B1; Mon, 30 Nov 2026 19:05:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17E946B05B2; Mon, 30 Nov 2026 19:05:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D6FB46B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:05:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5F7A2140C7A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:05:18 +0000 (UTC)
X-FDA: 85493469516.16.A2D8BC8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 972E416000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:05:16 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=uuyZhaz7;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796083516;
	b=wM4/9PHOkVAhhfUdiyNOw6ufBgQ67bL07STJ96If+S9s6mvVx1Zjuqdp2Oy/yuEF+l2mM+
	AfM97yTCi8E0CI+uXoYIRyWXxedQw5X18yUvkNdV+snNbLItVU4XEoJ22MRq/TowlPrZAo
	IDioFBEPbgEUpZlC5Qu/T/eQ99Qg7qI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796083516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zQ5Otyh6U2C+lHvF4WvNtrxgrYpCMtTM/YmK/Pa2RcI=;
	b=NPfiHGvBoxevEAkBz1iGyCY5Lj/uQMU0n7fVK+KgwiziQWGRmxs5BVGscnnqET6yxoA5VD
	RpTF9ow/QiQ4ClT/MrwOMQuDZb6HjQDnUCIHuruD3Mu7CjOmSNGM+mz72dYkLiyPgE09t9
	ISnbLwBXrr31YQr1XA4kJgrplfEFJ6w=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=uuyZhaz7;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD2EB60E76;
	Tue,  1 Dec 2026 00:05:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0698F1F00893;
	Tue,  1 Dec 2026 00:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796083515;
	bh=zQ5Otyh6U2C+lHvF4WvNtrxgrYpCMtTM/YmK/Pa2RcI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=uuyZhaz7UK2PWyxpPfk/9n2yeuc8OeP4bznLYOmsFpFhaBDftlmRpXAwsk4eqPmom
	 VGT+B9jXbjQnJbcbMCKX9ujfMGxf96wqR/UxVtvYF0FIieeYrGyCbP7QAYgazJuJaf
	 2oXDKceG6XecAdt02XBGpKYGrbX5hO+joNSyuD4A=
Date: Mon, 30 Nov 2026 16:05:13 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen
 <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Thomas
 Bogendoerfer <tsbogend@alpha.franken.de>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann
 <arnd@arndb.de>, Kairui Song <kasong@tencent.com>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Barry Song
 <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie
 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Johannes Weiner
 <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko
 <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao
 <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, Anup Patel
 <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen
 <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Suren
 Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonas
 Bonn <jonas@southpole.se>, Stefan Kristiansson
 <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org, Sohil Mehta
 <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page()
 in compile-time folded pgtable
Message-Id: <20261130160513.b6c6fc2c27f764dc2dd96ee0@linux-foundation.org>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ei474ycsk33qajh7e68g1db8rmo1ojjd
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 972E416000F
X-HE-Tag: 1796083516-410382
X-HE-Meta: U2FsdGVkX1+/ZFyXYJeLeu9P2Xciq6N4uQf/gpiDi8UdGXRkGwXUqS01mw8g02tJswPfB4K9bU/lNWfZ3M81jYm+DBupJ9KGjddZP25drTaaYWjrWTw8Oagc5iExR4EfZZN4G1ESivmkRlDhtvL0dN0Dh6eokKcC2lhKi9pp60sxds/679bps0kvHG45BnwHcwrGDevdbK74jiDKYjOCfLiIOASh9TL/fG5tOdQEZNA/quKQ2WwM/2QElKasDmE9G5mRoiZNbFX52NXnr67XjPNDCqErszwNkfP5cGpNjkarHoy7TuRT3OuWuSbvaowZCOy/pMtG9XexMhry7dNnmwPcizaTR18zNbC7prb7ZynJ/hj5wr8son26i/BfGq2meOWxQgm041RjBrzHsKeCJcAFKWZ3Fl0tr21IoVZqoREDIFMLUYRkrqJVJGmAn00JnsRX/xiBYRZkoqyPTsHz6kKCm8qBY+ibwceCwdV8Oz6rYkI6T71qKuqIUOe1rK3cZkJdYX24mm5kcqbIOiShl+s/Ztp+k2H5y2DBTHOsOMKyr9QQAGKdSWP6lMe7LtGzfOKdcOOfRC3GNBHJqZIIhvAHqk0jD/i1tX/2NaHl0STtwdlXlVE8yHVs1gKCMo3c9T81RoSbnIYIo8oRIX2pEN519A4A5aLJ2iwKYWzdfqzoo84ZZgcTLvtzRcSMmroOIUE+X+mFsIQQ9zhMZYc3aRhfpPcblFStL7TYeCZe9wciPoZXCEVEozxnJJlwPdPbjU1kyqyaNzG1NekY0HDfNxNmyMC93+QtxAtpG4hsTsuYOl4opRDOzlMgdAlz0wItDmw0rPNtPUzxJ3XPnZ7/3nbu3WHC+CXJEWRP7iMbeg94vqYKuyhGMGDmRylCpj++lEVMzRmsySv12IspkDz31Z/Xy8xeuhaNtSv8QaK4uvitKVbD9Vd3KXiKuq+nXb/RPjWoL2eofqk/T8qE437
 arWRg2wh
 0EGZ+PH5JVwZuu6NQ1V3mN4gHvEegKtNDZyS1qTaljkMErSD8lHxFjnNSKJrlHpEsqVYgM8v+f1ZpD5mslNX0QBe8MPUBY6JHzGr3Y9JY1p6cWzFtsJ/VIVKHk6rEPIMfOcpixNTRueOq7s/K02cn8jCN7Zn73mq94BCl/E9NEdNo3B+isfFtZ5ik9AmfXKpofJAx3ZDOjCUsnjlvCHrq2pskum9nkJop+TZ0fb1ga0fDjICsWk8M8VeHrjnEqlQp+KbZuCv7WtvqlbXdw8+kJt+AnrGxUiTvOLw8mMFcz335CfOhpjHVCxO5Lz9PA3K47yUyuzTVWqxjHfe7s2iC81dkso7AAZA37cwgHRNPvtExi4qJPH9IUEskBoTMdy0cxLRLWCmMbmMEeWOhgYwXeaMghZiU32tU6DY887irCtF8TSdd5mIMLyiTqxpL9jYvx7dX8sf2lFuWuarXrsi6lMsmD3g2uYEsyiPuP5RQE4h+WS/RqCqt4kvkKdxAy1vtv5MhVmtpCF7rjpKsDZbAa2v8dRyifkZE1K1U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 17:18:33 +0000 Yeoreum Yun <yeoreum.yun@arm.com> wrote:

> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expands to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 

lazy drive-by comment:

>  Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
>  arch/arm/include/asm/page-nommu.h           |  4 +-
>  arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
>  arch/arm/include/asm/pgtable.h              |  2 -
>  arch/arm64/include/asm/pgtable.h            | 23 --------
>  arch/loongarch/include/asm/pgtable.h        |  2 +
>  arch/loongarch/kvm/mmu.c                    | 20 ++++---
>  arch/mips/include/asm/pgtable.h             |  2 +
>  arch/openrisc/include/asm/pgtable.h         |  3 --
>  arch/riscv/kvm/mmu.c                        | 20 ++++---
>  arch/riscv/mm/fault.c                       | 52 +++++++++++-------
>  arch/x86/include/asm/pgtable.h              | 14 +++++
>  arch/x86/kernel/cpu/common.c                |  2 +-
>  arch/x86/kernel/machine_kexec_64.c          |  2 +-
>  arch/x86/mm/dump_pagetables.c               | 18 ++++---
>  arch/x86/mm/init.c                          |  2 +-
>  arch/x86/mm/pat/set_memory.c                |  6 +--
>  include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
>  include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
>  include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
>  include/linux/pgtable.h                     | 69 +++++++++++++++++-------
>  21 files changed, 369 insertions(+), 140 deletions(-)

afaict, this series is an unquantified speed/.text improvement?  That's
a lot of churn!  What actual benefit are we getting from it?


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7D78606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVFCl0gy
Received: by kanga.kvack.org (Postfix)
	id A712F6B05BC; Thu, 17 Dec 2026 02:39:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FA166B05BD; Thu, 17 Dec 2026 02:39:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89B1F6B05BE; Thu, 17 Dec 2026 02:39:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5CF486B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:11 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5CA78120219
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:10 +0000 (UTC)
X-FDA: 85552674060.10.A107496
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id A9040C0019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cVFCl0gy;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493148;
	b=V6DczaAjuhXMLrXJcSoN8GjuE2ZJhWX67V18eSt1xvjO92JF4ZDtUN2GmQkKGYGKlvvsoJ
	/wksxgB6ckUjrkPyyp68Wfimc0O3dunHrMTScUnc99p/YiEqpg3dZnHkVp0pGPvxWfJPtb
	FvNhss0Dlf8+RJrcHsCLrm2tt7ctHkU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493148;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sEqXuAnhdRyYeI+DxXRXP9De1mLJgufXXGNcJsI0UDc=;
	b=HbaqFz4lwzm1d7itU/h2huNtyw0IIPJOytV90VLIAD1N0kc54qWfYXY6mvgjw+091Qu6Km
	te4irVM7nx3mjU8+3Dm3giKvtPuVzBQ1qt6AINf+XhKZJDoM1bn2M23cm1TWt7MTZFqdDF
	zNMnMtfUQqUl6HVtcZuRfL9vijVSnoU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cVFCl0gy;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC3CD43396;
	Thu, 17 Dec 2026 07:39:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E001F0156E;
	Thu, 17 Dec 2026 07:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493147;
	bh=sEqXuAnhdRyYeI+DxXRXP9De1mLJgufXXGNcJsI0UDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cVFCl0gywk9SOuvgCD5g9JPWg+60lwHaYLXjG3O7uUH7T/Bz3uPwAKzJFhf9R5cNd
	 ScSqyCgmmEG0YpQwu6dYQpngiCcP/MkTLdGx0KDSu6rf///H1mOL3IeuTkD9nTriOM
	 BRgx/8NywQUUc5t4u+1zdnj+Z0hiKnef+yuhXaZPF7ZW1AmZqenQH5zSYZNMpjoL7a
	 4Lozg1Zt5eUqUdNzMJM5LpzxsHnXJkHBTJtGOCdjdbtJBqPc5GKDVjm8mb63meruwC
	 8TCQ7I3IyrY6iaqDqEojX3vEzk7mTWFvLFtcFk3QyfUBnc90MgdoTwDgrbjKGMxpbM
	 AVJsJo1HKrc+g==
Message-ID: <sashiko-outbox-274708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:05 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A9040C0019
X-Stat-Signature: kh1pgfxz3f7hnnpcknzunto6uwnn7doa
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797493148-971112
X-HE-Meta: U2FsdGVkX1+C/u2o3ucYLxNgh102mDKL1FTKXoKWupqX54PGjICe9RyCm1+H1Hj1lauAL8BjGE+WqCX+S83lySy2YR+CMfTExwX6K5oyykeCTG9BMQCDRjoS/IvC7TJoF24d145u981ze+fAiVzeqQfzjQZ320hLxesneLvZT2Mu3Gr0devFg8vr2JbxpLKUNwBr05/3oSi3E2tcCShmUgxkwakGlcyPb562oF4er7E3cyG2hOqFgEyDMAvvW4/LKZZk4FRCTfTsUNOSjaKV7EvROa/S6siSwQLPVj96O6jqVBlT/Yh+aZi7Z/ZMQoIHbEcw+vPG7vjcgdffuetJKy5MW3/iKoSvnc/TWHemuRX5Q3UEpf/U5uBb7W7Mz5xCMjyc9YMo9/edGGDdh3atjH3wQNBJfdL4lgrX/1J9pehSyznsPgnRwUx+3QQtmLAJDZuwzSvYDlVQlx4mAoHwDJKPjA2K/+EOw1KjmbQexqqNPBnPUEJAKx17ehgbP2qxPXSxTXzYXYKpDs9+VpPPD+5L+Jom7BOXE8nm/YpQAsv3zOYHDAbV8x0OsTR54oJBtyqJCI/OFRIjJdTtb6M2NjLwdo1tQj0nk5UopTddgaXR3h6URS2wsq18bNsT5Kqnu5G2K7UvrdTZChq0K8Fcz3HD9ut2PXSEQeWOmio4EJ7z2K0m++2srkQNUoyw0wqBc33HOnNMutsH2WD/4y7g+yhAraCBv5mwiOScE+4jwxTEI8tmElBoOHSjMvQvcBCb9zPAe4xP/9ISoC/EIljhyhNvtRrRagbmAmFwyGt/nrojWr6ULiOxMbQsQiYXAvuJXfTttLovvyjklSJaBFYtG38bo9AnIqhHyxWwvrILr1DzjP6XZl4Z23iqeZ2LWkOovHb571VHAyktrJSZoqoB/maZ8f0eJgOH7EnuTM0OmeCvDVUQcTOSyJJQBjhAyhPjUHYehsWpcsWy3X0JRBH
 qYS9R7ii
 WQEGRit4hWB659YjTqFCkk6RFQAU7jeFpvA7X9w6Y7WdDhPOWnKvQ+01Ec3YLdtQGsJDDRmbHqxF+ILQ+rsCmkQx2TJOLFZFG2Bd/9ZZbKgsNBcZds1qe5zaQPIsXIitbQNJlmn9//QzcMA43tIgzlHAprKsq5k3uI4HOl/MrHS4GgVuKu2dKLkRG9+CHaIFaDKLJK/6jr7cMJdVsDvHWMrfxoKuc9mCyfhnj9XxqoyugKeGU0K2G/QuVsfhGoe7EPvwFnBYLMhCpNx3FvAWzmLjeSzXLs026+tcCcs1+do1UnObUInnn6Mxqxzvn8E90ID0w3h8/k25dUDHXXra8XGlUnkYH43Cn9F3mLktpdRy71jpi4GQTtxiLgbZncLT1gS/QNdcu2BLg+5Yy2831KvwjiDI+tHUIORSvMO1p2KY6pGx/yMYdDv5294GUkvqO9Jff9IJ3tzKfu030XlR/E3IcteAEJn969+eP0BUJzTNDU/Ud1RPskB/MIi4NSW4rI35awkipt2f5AmaZOV3F1EHqE02l2KlimAUDtifaDP2psWfhw/MCTCLb4SnWRDHg0gsUeUFWh5Rg0Dzp7bwb5FpQXCHS7R9Afty4+1knKoEW3Li6TOqKYV4/3ZUCs9grZDlZfGeqykWcm56tdi1EEyoYr/owBgT4qXThYR1TdkiiGjg75WbordFOtoTWSDOAWADPm1oyeL0LmIYaCW3jGPH5nKL76i5oe/B0mBJSdXeHPUWl8EcAFGnANzNNOO/u8MwGi6f7XIqOmPOSW6XCqBrNG4CIzaspq85OEWJaz8O1KcUTi47b2LSymdrPwIE8vhzV5wzkyucQWSzlOCv9crASYIrvj+S01xdVo3+YAq/WmnpRTkdDEdnEaJGbL7qL9XwEk/ejfaizeV/r59MzMhMZpJr8iGnGqPnNnVoDhI9Ww6TuoUXQEOT30w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: __folio_freeze_split_file() freezes folio before
  acquiring xa_lock
--

commit 87742be97cdec0982a7a293620d842cb7d93906f
Author: Chris Mason <mason@kernel.org>

mm/huge_memory: read i_size after unmap in file splits

This commit moves i_size_read() after unmap_folio() and folio_ref_freeze()
in __folio_freeze_split_file() so that EOF trimming cannot drop pages
written after an ftruncate() growth.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 49660d86b7df2..cd79003e8e7b8 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio=
 *folio,
>  	/* Currently device private folios can only back anonymous memory. */
>  	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
> =20
> +	ret =3D unmap_folio(folio);
> +	if (ret)
> +		goto fail_mmap_unlock;
> +
> +	/*
> +	 * Page cache lookups spin on a frozen folio, so we must not get
> +	 * preempted while the folio is frozen. Disable IRQs, which the
> +	 * i_pages lock below keeps disabled until we unfreeze the folio.
> +	 */
> +	local_irq_disable();
> +
> +	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
> +		local_irq_enable();
> +		ret =3D -EAGAIN;
> +		goto fail_mmap_unlock;
> +	}
> +
>  	/*
> -	 * The loop below may need to trim off pages beyond
> -	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
> -	 * seqlock, which cannot be nested inside the page tree lock.
> -	 * So note end now: i_size itself may be changed at any moment,
> -	 * but folio lock is good enough to serialize the trimming.
> +	 * Read i_size only once nobody can write to the folio anymore, as
> +	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
> +	 * i_size_read() cannot nest inside the i_pages lock, so read it
> +	 * before taking the i_pages lock.
>  	 */
>  	end =3D DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
>  	if (shmem_mapping(mapping))
>  		end =3D shmem_fallocend(mapping->host, end);
> =20
> -	ret =3D unmap_folio(folio);
> -	if (ret)
> -		goto fail_mmap_unlock;
> -
> -	xas_lock_irq(&xas);
> +	xas_lock(&xas);

[Severity: Medium]
Can freezing the folio before taking xas_lock(&xas) cause lockless
page-cache lookups to spin while splitters queue on
mapping->i_pages.xa_lock?

While a folio is frozen in mapping->i_pages, lockless RCU readers such as
filemap_get_entry() busy-spin on folio_try_get() inside rcu_read_lock().
When multiple CPUs concurrently split large folios in the same file or
shmem inode, each freezes its folio before queueing on xa_lock.

Because the lock holder takes folio_lruvec_lock() and loops over up to 511
split sub-folios in __folio_freeze_split_file(), the frozen window for
queued splitters scales linearly with contention instead of staying bounded
to a single split.

On 32-bit SMP, i_size_read() also spins on i_size_seqcount with IRQs
disabled and the folio frozen while a concurrent i_size_write() can be
interrupted.  On 64-bit, i_size_read() is a lockless smp_load_acquire()
that could run inside xas_lock_irq(&xas) after folio_ref_freeze().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D16


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0672D606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzOq0Lda
Received: by kanga.kvack.org (Postfix)
	id BE7786B00EF; Fri,  4 Dec 2026 06:07:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBF376B05B3; Fri,  4 Dec 2026 06:07:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAD0A6B05B7; Fri,  4 Dec 2026 06:07:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 60F646B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:07:13 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A7D17120332
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:07:12 +0000 (UTC)
X-FDA: 85506023904.30.522FF7D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id D1A3120008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:07:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gzOq0Lda;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382431;
	b=ay46h6W1b+uKLOzGm/LD9fBvG1IKR8gGg19THqHbL/jROzRUyTfbgJIo90GCu86VNkkwOO
	rxQ4l1MmReWZUAUyeOgfs8tO8AztE/R4AMJZtkEiAct+9Z8cR2lgiLvNzp451N+LKPz7lD
	IT1KlAigUgJHA2ixazMg9bxKjrTHfoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382431;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zJSr4z2KOrQqtXkSBhSY/AwN51XYYTrsveHZi/YG+3o=;
	b=a6+ogLfuJMxIr+qFPAH5MkpkL37JsaVsPwdH9+/94qb7RY0mnVnhCJR0otcIcDSGobbKr0
	QmIyhjIi7cHI7+TAViXf00Srs6Fs2IRcmkG6OZLbLN5KPsqjMicxoCXorqII4BHuevd3yN
	YJ9byd8+G1He49/2xsjOVeaAPmMV8Ms=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gzOq0Lda;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C96A7409A2;
	Fri,  4 Dec 2026 11:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5171F00933;
	Fri,  4 Dec 2026 11:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382429;
	bh=zJSr4z2KOrQqtXkSBhSY/AwN51XYYTrsveHZi/YG+3o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gzOq0LdaMgMjGnVpCNQddmnXUIn7nyxiskg/1da52+jh0L+Rb3scCQzCq9fAg3vIQ
	 X9QwJ8e1FWCtnxeS3mZmxTWuL4RJXUNYm/X7qMgHzhB6QFqp+ADHNg4WE81uxzEhrp
	 NY8+ilDhv6pdz+M635FKepCzF2jOgi76SYKSlsmx53eQSsuo549b84EWuQUzvrGpPm
	 ggI4YpCUWqp9hA1llINVFdVsss1QovaF0DL4jSrX5IGJF+wj6cWJaKHglWWJGJ4KA0
	 HmN+lig8eK1xqxFyeYc6Cb7R+Umlik5sfuaYMfa4pR+AAUFpsg0gE+/u29FRSuDYXB
	 M4QRD7xoRjhFA==
Message-ID: <3234ff7c-e264-44c5-bd4f-14f8604e0cd8@kernel.org>
Date: Fri, 4 Dec 2026 12:06:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 28/32] mm/ksm: don't convert a shared anon folio into a
 KSM folio
To: xu.xin@linux.dev
Cc: Felix.Kuehling@amd.com, James.Bottomley@HansenPartnership.com,
 airlied@redhat.com, akpm@linux-foundation.org, alex.sierra@amd.com,
 alex@shazbot.org, apopple@nvidia.com, ast@kernel.org,
 axelrasmussen@google.com, balbirs@nvidia.com, baohua@kernel.org,
 baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, bigeasy@linutronix.de,
 byungchul@sk.com, chengming.zhou@linux.dev, cl@gentwo.org,
 clrkwllms@kernel.org, dave.jiang@intel.com, dave@stgolabs.net,
 dev.jain@arm.com, djbw@kernel.org, gorcunov@gmail.com, gourry@gourry.net,
 hagen@jauu.net, hao.li@linux.dev, harry@kernel.org, hughd@google.com,
 jack@suse.cz, jannh@google.com, jgg@ziepe.ca, jhubbard@nvidia.com,
 joshua.hahnjy@gmail.com, kas@kernel.org, kasong@tencent.com,
 kraxel@redhat.com, lance.yang@linux.dev, liam@infradead.org,
 linmiaohe@huawei.com, linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, ljs@kernel.org,
 manfred@colorfullife.com, mason@kernel.org, matthew.brost@intel.com,
 mgorman@suse.de, mhocko@suse.com, muchun.song@linux.dev,
 nico.pache@linux.dev, osalvador@suse.de, peterx@redhat.com,
 qi.zheng@linux.dev, rakie.kim@sk.com, riel@surriel.com, rientjes@google.com,
 roman.gushchin@linux.dev, rostedt@goodmis.org, rppt@kernel.org,
 ryan.roberts@arm.com, shakeel.butt@linux.dev, shivankg@amd.com,
 shy828301@gmail.com, sj@kernel.org, song@kernel.org, stable@vger.kernel.org,
 stevensd@chromium.org, surenb@google.com, usama.arif@linux.dev,
 vbabka@kernel.org, vivek.kasireddy@intel.com, wangkefeng.wang@huawei.com,
 weixugc@google.com, willy@infradead.org, ying.huang@linux.alibaba.com,
 yuanchu@google.com, ziy@nvidia.com, zokeefe@google.com
References: <20261129-fixes_core_3-v1-28-f66094116801@kernel.org>
 <20261204063227.646753-1-xu.xin@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204063227.646753-1-xu.xin@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D1A3120008
X-Stat-Signature: czsspbu3s41853g1ey1m7ikuxg3r6asn
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796382430-242252
X-HE-Meta: U2FsdGVkX1+R531h9PbyYk7d/98ucusJ69ijZCFyf6oRhcGkJ/qiGIYtHRr86im+nfDXDnSswOMctmsUGaMOXACaa+SVj8pJWdbvnce8rDIkUoaXhlVQCbj14CNsQdnt38+0nmIpiSdrvi7ZrUUcZ7HRo4OeqdfJrvRcdsMNUVbvfyMz79DtWiJKZEQaLi18HxQkzPwREefHQSCwcUMHCZ1EHp1FxBbYtDKCCVxqqzSqHQ8WY7o73POyx/AnUFMV5w2f10VxwYMFbnJfBSd/TceBDIDtcbsv4SP4cAaUVc8fucKb3mlihhunrQaE9UOH1dMv7b9irlMucbgiQW2+GTNfjEbMX2dg2wKCnY4+1Ltvh5Z2SdEZjUlPSIBHE33zcWhNHcumvv214RCSaOJX4dYSqqU4/TzKyzIjgl+l3TOeSymg71QCFVWS0KMo//aOVdsICbDnCigd2uGjcXVQJ2ghjNg7RsOX7LghyFSttBHNOfJY1j/RwyjKdqvyr04BbWGeSTwkAWrJKS2IpeVJZyuZ/bs7dqXpPHwKCfU+ht/NT04lE5x73Ynq8zEv2bIsfggC0ms4Em1xZN0lMhNKT1mmF8S5vo3c7/zEuBUXcEyjAsDOGvZbDiMNO4Rfgyv74A6eNxiJP3ggPW08qIhFgsmV5TRAcecTdE4OfUlncZRW2S7sxvdpBYVdzAqHMwVXS5IpjFCemcYsGF3fTGXRsyYX252xVYWaoQa56lIzsXW55o681nWVf1Wz3I9rbfBYxjNjxz++tMQS341m2hz9RnxmKptAvSUrI6HG16/KhJ6JJOX8LX1Qcgl2MlOdSvyZJRJok8Bs4MSldmGiEl+BDVQtXdjlDRbFvzt3bBKF/ihSv0ByMFk9S3YvsBdNau6Hhq1TjQgNhHB5sDJRHJml+wHg16+GbiWrpKhkrY0oTHC89HzjF5RfF4B0ONOg4LImBmnhCQ4WI6kapmXRx9M
 gdf2cjxI
 10NKRZq8YKAUvCWF9UhxpwdGldphr1g0ZGSQeFBOrx6dykgRXj44WbKlXhBaT+OBzf4prkPoORdHATTL40iH8LxPzuDubJ7qKtP8gwoSoQhSF070DtlADIYrRAkDVS+nPzm0TauHDPHLd+VViOK18HrwtTmsUHlhG0RYDmxDL1ifODWC/ZdKcauApnGBa9jZheY0jXYool7qfkJa+DX8u4IvmLaG90FS8ck1Xrh+7ebiswNfADaANVXQkdUv6PKfMIiemWoBRmGO/EeX6F2zqyY008JLCfVEm1f5WMf8tg4HKxXCn/xBL151m8bNpdgLjszvQ+R/ZiI3HFeuYlobc4rXb7VBeVBN7dCObANdVBnPrvXet/4YqDZxPwYF9x0vaJr9JKsV4ockct1X5/hZwianBst531HF+llT6BDF+A0zxqaXU1/QrgMkGTkp+E2T5RLIYnznR7TqQL+VVUI0I5qyfrNLfIueZBmZ2YgEkTQwesQM2n9+0Hi5UNpYwPTWBAzfHX4YgysS0K2pReQ3iJLdPobBPzxMHbRdA5iwXp3B7HgTz4eueEjpppg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 07:32, xu.xin@linux.dev wrote:
>> So far we were under the assumption that only VM_MERGEABLE VMAs may
>> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
>> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
>> rmap walks) relies on related properties: for example that a KSM folio
>> is always mapped at rmap_item->address, also in child processes.
>>
>> We ignored one scenario: turning a COW-shared folio into a KSM folio in
>> one process will make all processes mapping it suddenly see a KSM
>> folio, even if VM_MERGEABLE is not set for them.
>>
>> Consequently, rmap walks can miss such folio mappings, resulting in
>> the KSM folio no longer being reclaimable or migratable.
>>
>> Worse, if such a process calls mremap() while the kernel is migrating a
>> KSM folio, mremap() moves the migration entry that try_to_migrate()
>> installed, and remove_migration_ptes() will not find it at its new
>> address. Once migration frees the source folio, the moved PTE still
>> holds a migration entry that refers to the freed, and possibly already
>> reused, folio: the next access through that PTE will hang, or worse.
>>
>> Further, if ksmd scans the child, rmap walks will not even find the
>> parent's VMA: the child's rmap_item references the child's anon_vma,
>> which the parent's VMA is not linked into.
>>
>> Let's fix it all by refusing to convert a folio into a KSM folio if it
>> might be shared with another mm. When merging two folios that are not
>> KSM folios yet, try both directions: as long as one folio is not shared,
>> we can merge.
> 
> Hi David, two quick thoughts:

Hi,

thanks for taking a look!

> 
> 1. Dose refusing to merge two CoW-shared folios might reduce merging
> efficiency in some workloads (e.g., QEMU)? 

At least not for QEMU. QEMU doesn't really share its guest memory with any
children, and fork() is pretty rare in QEMU nowadays.

QEMU sets QEMU_MADV_DONTFORK, unless for qtest (which KSM doesn't really apply to).

> I' wondering if we have another
> approach instead of blocking it, could we store the original folio's
> folio_anon_vma() (and linear_page_index) in rmap_item under the folio lock
> and drop the addr check in rmap_walk_ksm()? That would allow rmap_walk_ksm()
> to find the parent's VMA even without VM_MERGEABLE or after mremap().

No, having KSM folios in processes without VM_MERGABLE is the real violation,
and we shouldn't hack around that.

In this fix I keep it working as long as you don't have two pairs of COW-shared
pages. If something is already COW-shared, it's effectively deduplicated already
using a different mechanism.

So really only what's disallowed is converting a COW-shared page into a KSM page.

> 
> Or does exposing KSM folios to non-VM_MERGEABLE VMAs still break too many
> other mm assumptions?
> 
> 2. If blocking two CoW-shared merges is the only viable option, it's deserved to
> explicitly document this limitation in Documentation/admin-guide/mm/ksm.rst.

I think this was just one (of multiple, I'm afraid) major oversights by the
authors of KVM.

Let me see if I can come up with something for the documentation that doesn't
sound too specialized.

-- 
Cheers,

David


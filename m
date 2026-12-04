Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D1F3606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dK0Sl+0Q
Received: by kanga.kvack.org (Postfix)
	id B17886B05B2; Fri,  4 Dec 2026 07:44:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC7FE6B05B3; Fri,  4 Dec 2026 07:44:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 990DC6B05B4; Fri,  4 Dec 2026 07:44:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6DD186B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:44:29 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C5E6F160319
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:44:28 +0000 (UTC)
X-FDA: 85506269016.06.1E0458A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id E13C640002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:44:26 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dK0Sl+0Q;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388267;
	b=Yca4ziUvZvxsPPwuabsQzHopgFEy5vm+s+zumzlU3416F8cRvDkLVobOzCquAcwW5zfvHy
	TsDWmJsUmW9DsnzxBZsRsaUiw7uFERtUltLAVzSiJzJi3DpUiN7fvce35R38agWu839rV9
	ulIoGkhucNiT6WSJRJfeczVfu1Xw2p8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388267;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Mr86YiMbn4CxC+ZFAJAmhBn7Tj4BhEIMas68K0YmN0=;
	b=UsEeMsbOspDWscD0RXN6VSn7GYLIWK1bWTUIWitN0XENrUQ/m8CCmnFQOxcAYDC90ZrwbM
	WCAueUdnokGjBK+fpZjr4aRcX7eWtVtzcFGmZdmvYFb0qIXYVCckxwu8iPfToJf/GbwnVg
	pkwdDSt229wGLGXnVUCPfuKRU4LDcz0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dK0Sl+0Q;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 21560462DE;
	Fri,  4 Dec 2026 12:44:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13251F000C2;
	Fri,  4 Dec 2026 12:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388266;
	bh=3Mr86YiMbn4CxC+ZFAJAmhBn7Tj4BhEIMas68K0YmN0=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=dK0Sl+0Qz4b+j/YP1MNuLbIVD4KVWfx4xEIX9nfWx6YT2o22w58auH9URQyJGvSaA
	 +eazcOX+7EZ0mNVuzeD6uhG64JBA9wF8jQ6NmWLfc0Ot8XTx4ww1UV89W6w2xa5mSH
	 Nd4C/QRyGOFZTDrHMQhBg69OTcVR8Td/CECU0M+PNmhk/elXbirM0RDwxqxohnhBHz
	 nU0IQywR1awalfxacgv4f4etdXAUybOJ5FIKGFURMkWiRrPWsyz6Fto1RnCbltEJsV
	 MjRkhrvxEQO/hqsyBMeM8KRZO5KCLzWFfx1B5mJHf3lnEqaHZ2FX2BXaZAj0N4uBRB
	 Pu0B/IpmQh2Jw==
Message-ID: <d39209f4-7a58-41d4-aa15-9871d58f91fd@kernel.org>
Date: Fri, 4 Dec 2026 13:44:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 28/32] mm/ksm: don't convert a shared anon folio into a
 KSM folio
From: "David Hildenbrand (Arm)" <david@kernel.org>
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
 <3234ff7c-e264-44c5-bd4f-14f8604e0cd8@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <3234ff7c-e264-44c5-bd4f-14f8604e0cd8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hii7c3zssefqqfhakdfsqbccxy64ntnh
X-Rspam-User:
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E13C640002
X-Rspamd-Server: rspam01
X-HE-Tag: 1796388266-329476
X-HE-Meta: U2FsdGVkX1/+HnMh8mCddNHkpfuqXX5gY/6M2zLrmINIsyVRgWRDd4AfuDEq8F4XQQuKsQ45RJBXRFFniKVpLDIDyRDknVfOMvj46xcp7kRjKkF9W59X7m04SC8z9d4pkewBdPMWiJEfCXI7vtXVWjfy4rT92gTKd1P6Y20AuYkz13tRgNH/pxL/Zydn3L/DTXm/49JkwRybUBHzGu1OKZd5pHsT+eKiQ6cnDlf9aYC+4KAv3tmLgFT1BA+A29+f7uSnATGwOjlf5+lJOI648G4TTmvxZawEZH/+ouKKKj5lCc+XNRsHJT9apfjOhMZRAJ6hxhBbTLpsRb4T7zqXYvkXQ6Ks/LHnzeZMPA53Wiggd03jbBi3bTFP3fpzxefHxH9UqLSEkoyg0uvV7M05OPUTzkVbJJst/gOfzADwvDPWIjZ8A5FT1KePdCHFmShF0vAIPHsZdvakLXTffka+fqP7/zl7SLUfKxt0bGMkQ3t1KzN0nJvUZH1Adwwjvmelf6N8yzK0ADlscS55fEh/j+/Lf68CWK0lq5E1A8t81V2tkF4eMDdl+zUe31T9LVjbFNKn5RGUmQQgFsbpy1JguvOC8xEeJcxeiV7ijWBKA0D4jEszv0pNmpRP0TCVvcZrkl3ZdUavkNqpLbmfhDjCfYhhfSgHDm1xW/MzH1HBC3WjM/iTS8yflvuVGtlaeYNK4jbL7l4LxYjmMIkx8JdBsdP/bLnnik+pHeW/RaigMfL2EwW7So2FNv7t5oJjlMex4Ldm3xAgZRwk2ExMnW+j4rRU1+qUa8lRPKyxwtED2O/yRZFjFd61kBw/4r3mWaLBEnasgDV0tcvvLpYoXrISD1GXX8lpM3lTgtEK0lEHC/3D1xb2qbBjr0srDIIkuxjmdv56AuIGrmmwcHmSpnjQTfXk4oXZytLDyckea6XGaEBM+0T2Zd6eT3z/fpVxymJmxJEJQeNlWbDozLQC9DD
 m+sAZFAa
 naHbHtvb1MxZKLszNbKV7ESFIsjrNnUxcZrdPynzgD4Ns+VfWudvRDZIba8vx5wVi0DPVWbrsV545Dtpsmom+IMXOMTDjiSOB1+a+MByKKAvxaHvwUzaMlAxnedEBFvRR+NrAJ3fT7OCUtAXgY4hyKJ61MNzWaU+EBWw9z7AG2ZVG1ycfYs+k7DjJTqSc58PcmR8iEgwj83291iFq0Nwn151egbBGBKQBPglWeJ4vllel7TG5wzT0g3ZnK6qlqF8JtkqCR8V1LA6T7HzoKbqFgDcu8nnbqQ0CPw4Z+O/8FQQ/+HbkRdnOEVt59WCKyUjI7VMsrJCnBVZLv3ANKB1fmgf+Ejn2brHUHE1SCUBNqDHDJzgYXJ+gs19Hx27z7HnRvDmSX7xWcxBJln6Z0Zfj9GW97AywVGwv7MW0jBoF99n0E7JDR4fEfpjquxaT/SdpW75oGoOW+7p+gat+Ip1PwlEDHQrYLbQUZhR2VUMQ/EM+2l8ApKf0rV510X9noMEy4FcerJIEyiiCoYLkmGMMGi3VNonQgpxSYoLTVt7J1htu1NK6xbR5Kn97Mw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 12:06, David Hildenbrand (Arm) wrote:
> On 12/4/26 07:32, xu.xin@linux.dev wrote:
>>> So far we were under the assumption that only VM_MERGEABLE VMAs may
>>> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
>>> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
>>> rmap walks) relies on related properties: for example that a KSM folio
>>> is always mapped at rmap_item->address, also in child processes.
>>>
>>> We ignored one scenario: turning a COW-shared folio into a KSM folio in
>>> one process will make all processes mapping it suddenly see a KSM
>>> folio, even if VM_MERGEABLE is not set for them.
>>>
>>> Consequently, rmap walks can miss such folio mappings, resulting in
>>> the KSM folio no longer being reclaimable or migratable.
>>>
>>> Worse, if such a process calls mremap() while the kernel is migrating a
>>> KSM folio, mremap() moves the migration entry that try_to_migrate()
>>> installed, and remove_migration_ptes() will not find it at its new
>>> address. Once migration frees the source folio, the moved PTE still
>>> holds a migration entry that refers to the freed, and possibly already
>>> reused, folio: the next access through that PTE will hang, or worse.
>>>
>>> Further, if ksmd scans the child, rmap walks will not even find the
>>> parent's VMA: the child's rmap_item references the child's anon_vma,
>>> which the parent's VMA is not linked into.
>>>
>>> Let's fix it all by refusing to convert a folio into a KSM folio if it
>>> might be shared with another mm. When merging two folios that are not
>>> KSM folios yet, try both directions: as long as one folio is not shared,
>>> we can merge.
>>
>> Hi David, two quick thoughts:
> 
> Hi,
> 
> thanks for taking a look!
> 
>>
>> 1. Dose refusing to merge two CoW-shared folios might reduce merging
>> efficiency in some workloads (e.g., QEMU)? 
> 
> At least not for QEMU. QEMU doesn't really share its guest memory with any
> children, and fork() is pretty rare in QEMU nowadays.
> 
> QEMU sets QEMU_MADV_DONTFORK, unless for qtest (which KSM doesn't really apply to).
> 
>> I' wondering if we have another
>> approach instead of blocking it, could we store the original folio's
>> folio_anon_vma() (and linear_page_index) in rmap_item under the folio lock
>> and drop the addr check in rmap_walk_ksm()? That would allow rmap_walk_ksm()
>> to find the parent's VMA even without VM_MERGEABLE or after mremap().
> 
> No, having KSM folios in processes without VM_MERGABLE is the real violation,
> and we shouldn't hack around that.
> 
> In this fix I keep it working as long as you don't have two pairs of COW-shared
> pages. If something is already COW-shared, it's effectively deduplicated already
> using a different mechanism.
> 
> So really only what's disallowed is converting a COW-shared page into a KSM page.
> 
>>
>> Or does exposing KSM folios to non-VM_MERGEABLE VMAs still break too many
>> other mm assumptions?
>>
>> 2. If blocking two CoW-shared merges is the only viable option, it's deserved to
>> explicitly document this limitation in Documentation/admin-guide/mm/ksm.rst.
> 
> I think this was just one (of multiple, I'm afraid) major oversights by the
> authors of KVM.
> 
> Let me see if I can come up with something for the documentation that doesn't
> sound too specialized.
> 

I ended up with:

diff --git a/Documentation/admin-guide/mm/ksm.rst b/Documentation/admin-guide/mm/ksm.rst
index 8968ae3f55c0a..079db28bfc5b4 100644
--- a/Documentation/admin-guide/mm/ksm.rst
+++ b/Documentation/admin-guide/mm/ksm.rst
@@ -27,6 +27,9 @@ KSM's merged pages were originally locked into kernel memory, but can now
 be swapped out just like other user pages (but sharing is broken when they
 are swapped back in: ksmd must rediscover their identity and merge again).

+Note that KSM might not merge identical pages if each of them is already
+shared between processes as a result of fork().
+
 Controlling KSM with madvise
 ============================


As announced, I'll resend this series in a bit.

-- 
Cheers,

David


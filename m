Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1AE61606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdOE3hcp
Received: by kanga.kvack.org (Postfix)
	id 3106F6B05B4; Sat,  5 Dec 2026 12:29:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C0986B05B5; Sat,  5 Dec 2026 12:29:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B0616B05BA; Sat,  5 Dec 2026 12:29:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E03FA6B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:29:27 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 60F5280363
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:29:27 +0000 (UTC)
X-FDA: 85510615974.12.BBAF307
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id A5AF840007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:29:25 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kdOE3hcp;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491765;
	b=sgggQXjVPfnF79oNLpVtCIRME3booukQeqgymVamms8ng46PwpHaLZdmmWfaFCJhymB1cH
	XxLM5Bgyk4Rc9r/j2LpWh9XOOJI44A+s1y9pTWeWBqXvPIgB+pMQP10yPfXbpgBecWvqgV
	RK5kO2Q5mcv0v3nAGTl+mqvZe5KEwaM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491765;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bJ/aswy2mS/SZDluA0crDGgcJ6KdraXkCKumXitYdfI=;
	b=rd0/5g2Amb+sRz6f1R6S0RcPTiAzHJGCI61OwPxPRpMfztReq61LzAe5S6PXfePC9yRl0e
	C4j57TQ2k5bpEPlwd6Y0JnozSNVj3bsSNOGaNPkXOaQNIiWzyuZ4WJIIvdcpQhLmgB1Z8O
	JMoeiP/vvpd3FZpaOjR4vZpsg3mdbAY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kdOE3hcp;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DE906124E;
	Sat,  5 Dec 2026 17:29:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500281F00A10;
	Sat,  5 Dec 2026 17:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491764;
	bh=bJ/aswy2mS/SZDluA0crDGgcJ6KdraXkCKumXitYdfI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdOE3hcpVGPMzanjKYxvK9hIips6x7OaR0sqYYqE4BBxVb7oAHuwzi6MGEnxPrZKw
	 v1r6RT1dxpc1M3exrzDFYQPB7KWM5JfcMwWT4qeed0R7QVIorvJ5IN9F1pT9xG4q++
	 buiwbh4GaDEmRgb/6ptIVf1xnuGFRTPowpCJO3V8ONvoxVXpxVkkoxyW3XwZqbKU0y
	 Td9da0xkhY7xi3HCUirT4jPcAG7jky/lvvsnIL+xGqtRxCQpiN6GKJLfhzfTMgJx4z
	 TsoBUqu2KjzPfwveOnBI/D52UHMFuq9MEh6HXMUaDidWv55FufoNwJJ5TGqIA7ScZg
	 gZ2fjSN2RePiw==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
Subject: Re: (subset) [PATCH v2 00/31] mm: various (urgent?) fixes, part 3
Message-Id: <179649174202.9187.11362610617548800231.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:29:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A5AF840007
X-Rspam-User:
X-Stat-Signature: ejai18frsdzjr6jifcxshcah96ku7xy5
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796491765-438300
X-HE-Meta: U2FsdGVkX19eFLp6x8wLCtrmnYnC1L7YyvzRgJJ9k+SJqIOrcy65l4617NilP8r2o+nzYOFO1M1Dr9Uda4dtiwvKoB8ckcwepkjT52+lyH0bMqZMcguYg5HHgsW0YNeyBI2FQBEFGF7mRHjO5iG9JxaC9OEm2qThfwaaEcqCUXEBBJrYJsTDwKnyyRaFLY5CxxMgLC1qK2J/dWJDCAO8oQQu2XnVaXKG762wfFVwM6N3H1WT+uyVbRqychmv+LcQI0eLa0gNuYW7Qv9/gUI2QGMR6+AaoemUsdlAR6AHU0dUo5XPzyp468HxYByZZY9uW+eo+0Yzj8LyRxNFSlwqo/DaL7e+sUbY5TKd0X6VXOcdJeBiJlydZ+Dc8KbpL/bsj8iPEqX/y1absApe9l3q3qSYAw8GCY17cf+mrBX/VmBt3zaEmrPU3EbW1uDR8VVIlYCB/0WHEcu0GFfkB/yEe3OMt1trvvucB8Tj+2UAA+p5pEmevEObejqlj2fmZDyaslG2eEeAYvAFAAh/snxe79JbQPdlISLIJ8x+xgdRJs6+c6uLUiVsun+OOitpgvevAaHR2DHWM9ZW+GvL+MNdIvkYnHcNd0bGu3Q4CsIvF7UhLvghfA1+wxQzHkFamMGatSDayyb3AvCjPPO0TDwV/ghrNPEno2rIMEOrBgpkBSfbCdrYpUy/B+92DUetJgiuT5wACfrKdT4BdHtNlkh7Fh12B/B096rEs/j2ynPha6Hq1urIAWXSQHT6PB7Hz8vdXTLoNN4QIlHyo61Vq26wPio2i+FrtN8bjfdGo3NNmQrUbZL4xjXQBo4ipTpIuPHXSMbBz5JulIHE/MLAOT6UwurIAlA+lp+P0HfdDUV3ZLAyjDk7bGurcSICQOu4+sk660b8btpt1tueCcGAmMHoc1yIg9ulTOsmEopfoQHsD8nuHe3y8EWk29G1/TXRTn7LvPC4ds7TfpdHPDnChBK
 s8/y/sC4
 /84SY91TtvxxQc3hzk0frOqwJaC9gWCl7VWMZ0WOmmGxQkqroIhYs4FKmNSRds5YQNbRarfqceAcc4Nt1M3XrBLuy7pUBiufSUh0wnd7ZTG9JHS6XyPCJYLwxSRcyYMGU9kgdvUMI3UCJP/dLJfM6YuWFsJAy5NazbGfQiRuTgHcWMM4XGpj5+7tON/iQosaDOqt8jRExpQa0IsLV0g/fhYtYQsOcLvriJJHmdtJYXlBbCKlOGE6dzJgOx2sAfK1tnC0GUazW5SqxiOl05Kopm5/Rs6HoMY4i+UvIr99kW+Xn3sTTl6+7wvjFPd6QNiLkuQdfT0g7+G7EwMff8Wg3IUVBOApUg3ebvkRhSuhPKyzc1tphMrOVgUNYntGVuqGPRAX2i0oBwsNt3Cv7Vl7Eno4ptpVzArrFxrZQ4xXpCNkz4pwdKDLVe1VzuMss3DBtzJjm8t7A688ZbcOvtHiEUHyJq3Ch8GK0WuLab6uTW+zX9gjPZjaBzzzzowjuxSLJLsQBn4cN69KIgXK7PFPOyqM/9FMMyPTyighRk9Z2lk5nmeXX5eWdaKvMDJLrLFdFOLpMPfdrq03ZFmQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 13:49:51 +0100, David Hildenbrand (Arm) wrote:
> this is actually part 3. I didn't indicate part 2 properly, and it
> caused confusion for people monitoring these fixes :)
> 
> So, here is another set of fixes for core MM that I will pick up once
> reviewed. This time it's mostly shmem, khugepaged and some nasty, nasty
> KSM things.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: thp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[07/31] mm/khugepaged: check the VMA before walking page tables when collapsing
        https://git.kernel.org/mm/core/c/76cad9bd
[08/31] mm/khugepaged: flush file after unlocking folios in collapse_file()
        https://git.kernel.org/mm/core/c/ab22f6ff
[09/31] mm/khugepaged: check for uffd outside the i_pages lock
        https://git.kernel.org/mm/core/c/64dff956
[10/31] mm/khugepaged: don't wait for userfaultfd
        https://git.kernel.org/mm/core/c/5ee16c12
[11/31] mm/khugepaged: store new folio before adding it to LRU
        https://git.kernel.org/mm/core/c/5240bded
[12/31] mm/khugepaged: check PMD support with the folios locked
        https://git.kernel.org/mm/core/c/8b282f8c
[13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
        https://git.kernel.org/mm/core/c/d1c3f727
[14/31] mm/huge_memory: split huge zero PMDs on unshare faults
        https://git.kernel.org/mm/core/c/a790f45c
[15/31] mm/huge_memory: don't map huge PFN entries if the arch restricts PFNs
        https://git.kernel.org/mm/core/c/3e4a8939

-- 
Cheers,

David



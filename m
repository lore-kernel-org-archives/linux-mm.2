Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06870606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dX4Q2/AK
Received: by kanga.kvack.org (Postfix)
	id 20EE76B05B2; Sat,  5 Dec 2026 12:35:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E47C6B05B6; Sat,  5 Dec 2026 12:35:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D5196B05C2; Sat,  5 Dec 2026 12:35:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DD2CC6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:35:23 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6BC07C06B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:35:23 +0000 (UTC)
X-FDA: 85510630926.10.9989181
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id C0A3780005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:35:21 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dX4Q2/AK";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796492121;
	b=eUKbEORDXAr7fRtGjMutPFsfRfDMrzuZ7pgvZX8bEBjHNu97hdNEUa3oQD46xwiV0VrIb1
	ND2rOcitAjKoRGK3cswH32KUIuu6UuhUi9gmUqq8Q3epuYOUE3rslFW3zZYb4OD4Tq9bKP
	hbr1Ye4Hic1tQkzm6kuSwcTwYkSELME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796492121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j/a2stQcTnE62goKUcnd+DelTq0H/xGkwKnh5L3I8HE=;
	b=KazZhWIOVBuROfpojbtvfeJ1meWF/6rRuKNFL3JVIAspBgKMNwpTmgGqsnGYCoTPpOQkhF
	GwgcrwunAlvEw6s1aj2hqDhFbmJ6vPI4vOkLySQN5ukCoxacM0LGATKCQjP8GJiuuZhfkO
	c3LdgVevN4tY+/eIYS9hp74XKomHtNM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="dX4Q2/AK";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D0F6613F3;
	Sat,  5 Dec 2026 17:35:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9E11F0092B;
	Sat,  5 Dec 2026 17:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492121;
	bh=j/a2stQcTnE62goKUcnd+DelTq0H/xGkwKnh5L3I8HE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dX4Q2/AK2ejo+ubwdBhzNt9abhtnzSYTHpVL+FkhMAoJ16i4slcT98PAAH62WVhZ2
	 v24H5EqxUWiyaycW8D5oIiw4+hJqXH43D2vQJIGmWnJsG7aHRhAWYK2lqCQB9Lcc79
	 OQRhYd3zvoDuPIrHTV/+85w+t4bCkH0USmRPU/yJXH18corQzWnCeRRJCgcP0kcrn5
	 2likfWdBsd5GsPJzVxTRGsfAm7JipwfEymYggD8QgkwL5avqQyHgaaDXUd+AAUbvgQ
	 GpiMB9nmJ5hfsE4dw572uqXjIssApcfxiRAMQF2OEYEKho8iKdsRCAdQkKa9UTA+ty
	 Msz7L84WUFgrQ==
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
Message-Id: <179649209501.13412.7014629915488128305.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:34:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: r8uett11n3qz959sadtfre3jc1eabmwk
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C0A3780005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796492121-470707
X-HE-Meta: U2FsdGVkX18xOzdBAMQEmxB4GP4UFSN49/hFknKcEJy3p8jkKofmoYvx3jk1uZa3asPRtTdRiXl6zWEfK5ZIyH8GEh5txKN7iaQpRXRavq2rY9eKxVMJjXUj0FjrpMAsbVHgLHwAXa3Ojb7ft5pAEa5IWPDZLrsqYRuOk+qK+MSOJRboaPrqu+/soTBDHJ1LkQcdL8/b2EXluMGhLXYxz48/BdTOtHODYBJZNn0oR7qhogJuorg1ve4bgP0WNJ/yaczYKblFq/c3SiDRCabYKDP1FXNEbNT1hxTOgrlrC1/kZte7wc7dY8EciPPFg4sfFeKaBPWWaHOAO+faykXmCrv0xotJMNU/n4r4e5zz8JWPOUcQkR4zuw1t7pJPp/l9Xh1O4wTPAbTa65dfCA4qrArlgI4B3qxITQd+PlS2M/sam8iDZqBBo+wjU5tLu0KWlgVolZBXe53TiW3eZ1+r2VpY8LN0Ks17JE9CR11/TNRkNjpRTv/Bx2wcZU4C2i6lj+w6YA0EUTxrsPJzCfDQlg/1BvLGoBY/KwaNErxEYfcOWipyYMkr2kTDtXgZvFEtQ/62H+gxMDljUKWuW9Vx+S1y9BivCbSsruXo3Vxa/x8LwFBEtJx5OgdM8pfFv3Ihfvv14hvn93au1ZkolE/QsPgmjjtT6XmdG45s7lHYp/WbWskn448wffOkPAGxAtDZM0uyHnvxOpuZyF9bpi9gMopSSS5dijbVMl6mrUbZmzLckvPRc9z8rbwzkeCUJH7J/YirE9n88g5OsASsZRJqass1ThrhcAOnAF5DwY4B1VMMlKm86zqK/vlMB0o3KPMC8w/iS15thIgsgO58YcbqJM8cEBEGoXgHwLjuDHkLPIzNXsq6UUDWcVCt1HMrn19oVH6wZyzatPMoIpSPleKQSgdKq6jBMFyigT0Z3DWoLooVVuBN8zo2i+BIZw5t0rmf1GljlLGUQF9/2gWhSKq
 /fo+hwO5
 lt8xQpisoLwGYetUSwUj6lJvF3BlAeko3IhYlT0LKTyAGTyjuYeez7sPKa4KFH8sY1j8Y8yiXNmW4cgnnKIiQHLLkyPh2mDvBR8ifDf7MUWEPj3Hok3isBhiqpKSG/K2UGBTUsmR/ha26bksaLkCmIdBB1S0geh3qozVkVgyEJVj9YLKqpaLCx+EdRhdOFDz8nXlpebHCrYgp+PzBc2cXb5EYb4FL+RBUfApGiLo2oHxzMsPIEGqlOaLx4b5ZDBRDdJleDjiBjwWdmwHz6oZuwII17ObawiptJ9MpBn4HClELL3SJHEIY4pzof4GuFt9G1bUOnRWV+n6ait09GrozwlAdNqCvTUO5NHm83BuBCorq2h2PaBLstWa2XuWdEEIp1Mo8wvElgfzmLFMIQjX98u+/2eX7wH4OFy7dD4u0IzwQTr+kYvIXmGUiKG4mmEcUnetQrhh14LV9Dft563b/BkWvTnA9vfMo3iklQdF8Dlu6k493KKWvsRiU9zpdQrs08IBIPKBADGI+Zxmp3FPm0WSz1o4f4tV3VWjmmUioNPfT57xXUfRe3tgmg4/UWfATl3O7lSmUjJwoSVA=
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
branch: mempolicy-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[23/31] mm/mempolicy: check access under exec_update_lock
        https://git.kernel.org/mm/core/c/718b1030
[24/31] mm/mempolicy: reject an empty set of allowed nodes
        https://git.kernel.org/mm/core/c/5928dd3c

-- 
Cheers,

David



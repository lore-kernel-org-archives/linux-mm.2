Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75AE2606A339
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPc+HoFI
Received: by kanga.kvack.org (Postfix)
	id 0C9BC6B05B5; Sat,  5 Dec 2026 12:30:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0794A6B05BA; Sat,  5 Dec 2026 12:30:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAA0F6B05BB; Sat,  5 Dec 2026 12:30:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8583B6B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:30:26 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1E5CF1A06C0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:30:26 +0000 (UTC)
X-FDA: 85510618452.03.FC19246
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6DAA82000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:30:24 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IPc+HoFI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491824;
	b=1vN1zLki6Dq68iTxNXibb3YblJRcYFPpp1fhKu7OmO5wyBPzcXk5FpepcEHZH8zQOFKcqF
	JcMQOJ8tkeifKB172D02G8Om547S75ExvdnnNTB2JYW1tlgC4pFz9bnTwuFHeR3/Kma4ER
	e7UM/0Rryj6z3ZLiqLOQfYYXlQSRxv0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XKI7YVIm0fKzileXe8CYxdk/Y1a/LwMDpB2s7YQPA5w=;
	b=hXTAn4HuPU4hz496wZ9KWq9QPMHOwIJ9PQBxOwUSLJvq0h2euIgxvuol2FhZ8n3/aTo2oU
	7FYBxP2mqBTaE1zWXNiw3k0pQpPdKKLKJYG4MsVt4xkT2rbX1ovCBWzhkypw8hVvHauZVc
	75t+sWdVHgirYQ8Z+uGAWi+iNq8dsio=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IPc+HoFI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00901612D1;
	Sat,  5 Dec 2026 17:30:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE17A1F0092B;
	Sat,  5 Dec 2026 17:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491823;
	bh=XKI7YVIm0fKzileXe8CYxdk/Y1a/LwMDpB2s7YQPA5w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IPc+HoFI/bckpz8D+K8H5Vpv8vou3y3+nHPRFMVEdjivScWESOtjVlXu3HC4lAhUO
	 XlFUHRaZT8gbJpRPtr53YbUoR5T/mShd7sBFcD0PnQOtpvWA78zRuMFVJS8FEdektC
	 bME4yoYJzWYb2Bt0fpNL9NArfGi2kKm3k5lORTr/KwQzYfrs8zWqSen1oKpEC2HP99
	 IyFIpvsF/sylsqUJYH5N+OL4I/oAFwF7Gx+xUibiwgFm6HQJYnqdhG+FKMrO8boZlb
	 It6zZT8OIYce+2ttJdsPQOBYRWGhgaqA0QT+LkbFRxKLXpFLgQnj3HXFVYCiHy1Jzd
	 bQedXpvr0qv0g==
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
Message-Id: <179649179747.9863.1331480738838264926.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:29:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6DAA82000C
X-Stat-Signature: tq5fcpst6iumddicgifq3kn9uqkazcg4
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796491824-866271
X-HE-Meta: U2FsdGVkX1+HOIBHBMdNLGi/TvP5Q0GYohLoj/mOnBP+aHJES3nNgDMmvTa4gLvLNX3JHoCv8mZJYQGWWPdRU996PO37nqlcbdyL3VkOI1hJxkRAbjaG+B6+1LWT5keR0GY6C9nB7ZwleEGbvnwve8I7Z+IdWuT7qXLMFC4mHzsr5aiRb+YGUEqGBbcDQh30bS9P1AWLI3Qb5ivNETR3+c23YZwaVqc/zokf5QgoSJE1hG1NxmfE+sovtF5G7b4oQSVXxPyvEnsRD+V2u0A6kCdmly+HJIraWPcsjO2mv35ZoJ4y+fm7tbF1lQMkYK+SYOfWIGo3Sp1ELDd9JBoSyunao5p+Ng2E+atoRDa0Q8x/BAV6kHk4YUONLPeqLJyX7UkeTD7LYEDoEKby8u0yHze5Cb+ikBBPOwNH7zE3fp8K8ngWl/dIDkRAbU2TTc2zsc8Pt47Ye4IMI7p88yrVG5Q2eRBgKRxhRPw537KSBT0saqHXJKDTpZoUeSimyqcYATLRXWvjbK8xsek2E1QvD+dUspc5j2qhO+d0YXWdXRnB9rl88MPyp2OIyK1d5ybFwXoUHtfCSCae79bdlope/VYdh5AtFzYd+MHSlbpqqlMoiv2KvWud5gq5AJy3ToopmVxH6/Cy48MPfKcSi3y+pbDdueO1nPP/AkKeo5x5LH+UbbPDEhhCBdLU7pgOc2c5cCheIbQmHbNr/RYEmZXRODaNEgyExS5i254daObBJu3vLPtqOlWePmawKp3ZWC3gcw5+g+pzNetFfaWpz474Rm7oo24zn1j3aQtU1Kumsr/nfYRb3kDH+3HuOZmtLrU3NO4wSWBLmLdIr0WRa9Gw8sdF8Lm/gHodvH1zmjunUzOtPkohJAO1zkLriCVM71hXTJwL/sU+I1IoeTiTF3MNYNBqLBCFSDXGkNCZFQM/FBpu6sXRuzotr4I2f0bE8XUahVRkG5kXXAg47KqevHk
 uHxYdMLx
 aThJjVZ7orsSqagUCHQYOkuTHciG+gZjyAf8wTmiSSSq19K9NM8nslJG/oULCjNXe7ECsJLmsipiamC+Y8C555KBHPitgtScztqR82WxCpKNnSci8YXj8eoC3iMvy0jDcR7SbaLZPJbdcm4ZcSa3FIGdTBJJoiXrTNpXNYDqyxVZ8EcSITrq6S+UGCo6dBOODeAbqXYU/MzKq5IQ6BT/J02eIbwM+G3j/zQrPNoWA9eYOVBSJ2R+IDrUW912FoGLPxQB5e9DbLfEGbMOhfDZU6KnozhdwJdiVo5Mf31rsjH+0p0M22YwNPp1OIm8vhJmCrwrhkynRpItu+ynFwuXCS/Ro5cBW2uB6Bx0ujJiThkrLk5MnfL51aUOeFuZoDlVwJrnbid+uuQL1UgXvtLIhI2CaakSbw6LHuMlBDo5w89OtvZg0vgRCuhwON34iB063k9oOgbRzMEoPQ71rzskHGUtbqASQg8AOPR+2XRESBh5s1GT84oLRuAIN45w78uv9oLxd/C3EN1PNNXXyiILPpWM8oF918L0eAqJzbSeFbuOGS238DqOmAn8FUG7J5P8OS9oQR6NZT4J0ouw=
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
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[16/31] mm/memory: don't clear a PUD leaf as bad in a zap
        https://git.kernel.org/mm/core/c/e3a34863
[17/31] mm/memory: drop the swap device ref before do_wp_page()
        https://git.kernel.org/mm/core/c/4123607a
[18/31] mm: consistently check MMF_UNSTABLE when populating in CoW mappings
        https://git.kernel.org/mm/core/c/7770a483

-- 
Cheers,

David



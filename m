Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBA31606A695
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mh5dPTiK
Received: by kanga.kvack.org (Postfix)
	id C5F136B05B7; Wed,  2 Dec 2026 16:32:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE8A16B05BB; Wed,  2 Dec 2026 16:32:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB09F6B05BC; Wed,  2 Dec 2026 16:32:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 744F46B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:32:11 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 091DC1404F6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:32:11 +0000 (UTC)
X-FDA: 85500341262.25.3B3AEFB
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0EB812000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mh5dPTiK;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247129;
	b=NCZxYBE3HkJeTyHv6MQwEBMs0CyY0xWY5U7L5WoB6PrG44RCBXOpfbg4wYMZtrM8Aw+irS
	gLVZsKQBF+117TrfKbQKntOtHiN087CjmJ3ywG8oD25hlCemahVFpSYzMIUtCglPYI43YW
	QO2JPhh45rFadtKOdY0vf3agV9J+72U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
	b=sRgX5bp/lINuIaA6MLvhr2BFJkXs/+FFtL4KSaaz1BIhzhqo9yQUiG+79g5yAK2+Y25T5X
	Mo/1gRQMpW2Dyr9sDK3f05DUzWFoXSrFanTx03Knl4GCknjlisAjFnvx3OPgvx2b4bRVAZ
	qqTntIFWjzeL/BGsDS/3iT1+ltzUeIs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mh5dPTiK;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c5b6584ceso97876521cf.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247128; x=1796851928; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=mh5dPTiKESeTt1nCow1nW4wT8MAHR7HGwX6fVONAL7qcoOHBE/nkfZB/5caF3xhmA0
         vfMNcgyfOI7AHaKcq3ltNngxUDK3pTWezLem0ZHp6oAVxpzlzmyjElbF+5+/8ta5lzV4
         rz2JIzckrkuS22sxZ7vmGsnZdXSkqg9avRJup+F+Yl6eBzl/TbDH1BaqTmd6FcmEXywO
         m4ELBTXzc/k9j0t9P8ot3Hd4U3MGZKnYYDZNRwMLD8u9A1kZQ1YfDYnSYDdCG7RcHnN/
         mM6FLLSStVhlFZBfcZb2El69Z5Vc/3FNL3UogxubFgkzN+C6QjP8v7Ag/TOdJiXoQFxZ
         N6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247128; x=1796851928;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=kiThkgOlV+lRHSLVCgdf+qA3OGhzdmbgsiXAneJfMhfbI3xRWbtFLx2K84/ClvwVVI
         PJ5p1OXICE1YbniFAAXbz3R/FzKxqwFnz/U6GIVOtb2wjhb0rvx8FqLfj7O69Pvq07jo
         AriHSYzpamns9155B5jGFhdXBwrgMa4eWmBwa7m8r5Ijz+dMqKafDMZ3CvT0yWEugnLD
         spnXgFgDa/NsGyQMXYZFRRw7oYwLZ1xhxwY86kjrZ+Uf6kXIfZr8BaTO+m/wwRPRNx9A
         b/6uoOhkuV1xV7L21l3S6fgriOZ6/qVvg+QxkyoJySUuVkrt4n9T6xUuJb39/pJIZdvh
         NVJQ==
X-Forwarded-Encrypted: i=1; AL+hErFxDD1d49ecBXugrnuI8VDwglb/hNWZD+nTwJYHWicVVmNUnzA0LhhYSIqYnJ1gB6GT5JDXBil8ZA==@kvack.org
X-Gm-Message-State: APuU4Z8S+Kdt+MKwVCtHOyBsBSubowUBV/hGyhc29HeV5BvWneY0Z93F
	yigMb3fdUQp4NnbFA+awmKzENlXBWND8vCgkaQaUre+ZqE088a+MMNyBjScGJLC8u3Q=
X-Gm-Gg: AZFdTZeU2T0UcO9Nq+1hlWCwohrFnT6GVJ8uxP4195N7aSr+FuLS5liDq0NgM1hJC47
	orhhBftxhpF37YUYyd4mrOzwbCZMPSFzBFGy5iAUJPlk2uU+EhWAGH1wGMe5zUuWwNnn87LYS2Y
	kqep5aZv0uOA5OMZoUv9ZdKs5v9JCamSx6dvAp8H0kmNO4jp/Y3LZBKKntlTUR9bYqRc3dbOPxM
	2IcGNSfzRN7Z/U6zEsZ2S71USq5YkYeUwlADL4vUjFmP81GwMV3S10oEKhj+SwwsRO8I0UNdlLc
	rEwHcikxzZcb6/LtQ8Q4+gQPsJs7b2u66jtXSfizeKgRw27c/4Iy41mgYQ2STnocCQvnARDng0u
	7OhBzAQnGZwsLu6+Pzzt5ms0sWTKvrJvbB7XT1ggd2ntKh45DlsIGtdXEBEEm49aiGW93Q8X/gl
	VS+yWu5UbJU3gYKg4HcMSxUgArFj94f0eAZuDCPoj4JVQY6PYYS/hLMPSPsY8cHN8QwH2eJ9nic
	NSnlf9F0QC9FHMYf3cfNZ4K7kWi4l/4KS6X31dfPltuR/7OAJtAGixa+eZWtc/h5oeB3fQpvAVI
	pWYOS2Crb8m0pvekN0utwRytDKby0d17p6eKmla8VZGvuLbqsrF5E6LJS8Xm1mEINPfpe0uIuKg
	N2qZPm7Y=
X-Received: by 2002:a05:622a:178b:b0:532:f0a2:ef4 with SMTP id d75a77b69052e-55d769b8ec2mr873495081cf.26.1796247128102;
        Wed, 02 Dec 2026 13:32:08 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm341828301cf.25.2026.12.02.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:32:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios
 in collapse_file()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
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
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:32:05 -0500
Message-Id: <179624712584.2841792.3669492131184045443.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Stat-Signature: 74ofs7o1pzydbecg5mh1nq6kkwz5payq
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0EB812000C
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796247128-177398
X-HE-Meta: U2FsdGVkX1+YXMD8p9INDUphBpP35bxBsjSQJviQxh1oAq6y0xRK+YaaCRpIOqj3xb3YfmyZxRYCysi70rxSKRm4VWFYL+nYhtJQ66XmU5esL49loqVMXw9vzPYMO6N87uKad6zgScS0GhlZwOHu4rQSCbvNr6hNw6tdvCBngIjC3aUX4VGqLP8hEVK0hMhgmtGuKBV14KVA1et0uUIKGCwl1xJpXOIgDM/qzbVPSrjnEeMll8+DBegihiJ0aDrNxsYCuqNvEH+tYuTCzE0hN7ditdaxWEQ0IFM2gT3H1ZW9L3UW6lDre9evTeHD61pQEN+wn09/LObJVNzWNamoaITD/YPN/SN/vGz8RoG/7rS6wFuuEBFSHfZlzglRbNeGVc/3bOkbceuSfvx0f3In6mUdOXDb8HyCmpk7EwGJqONG6jhP3yM3rzQnFcDbw0zH6lqIqDfHTBr6CSUoCHEiFkQjhNW3ojlLj/r9XcFalqlk4nR0Q0y2iJJ4n6TaR5HKDiJzLzIDret2pwvb7zwscQsC5pwLHIVV+uNj6+PqJZReM6ampf80VoSFhqZQKfHC9hbTMGVROnYWJIZNh/Y0BX4W34GkEnrWHQ1gmPC/GK88SoxtUOavmN83sIX/HEoCCqVUW/Mh+shpXulOIMiYT9JL6wTuR5bkJ+RmNEeYVcNFNQUSzJ22F1TlI0n6udz1qxESf3CNiNvquJODNizlN0sXnRgezxjoF8NxioT+tZmWQvSSQ78SyyZinjZijQPEsa1UhT7x3UHUe+dIGcKEkQ5DZmtgGTMXsjnjh7sbUAvHUs1KRjyZ+oD9mRrOcpqaoG2gUMoG+o7hXZX0Jwxwa+5E6fbcZQr7BNcMi4fObe0Y2Ht3pjWYXCOJX91w685R0XssPKS+DvD2ZfSu+i2QInKUpcBVJgCFxOR01ud2Z3Z80D/Kx8Lbfl8cxdmzS1Dk+ldhbnAtgsQ1GFPCwSt
 H+/SOJ8h
 ZEC+fCpEVHFZYRfTDtphAZ8yVKgwbGSUUSi9ZNf5kH4avleebQv8tsoKQQt4KqwpWWoi0HH02M6g9tpQLr6NjY1L4zCX97n+ApLwrLaPNq6N/oWeo1PlLkUm+tksLZxAcDplxlwzWKWZTnYgyr8fP5mctUFXm+6AXYJX41rDax4dI4Mu2D+dbgX2tSOONUsiP33afIoPl/VGpdYLDycXDkjajq37uK5En7F53F23Ss4fq/JEnLuHReQ+ttTigbRVoSDjYiIeC9LMRwSck9Ec2HfIymg/px8FVwhanJzs7W5XO7uGBMGWu0KhQ0Z2ZxUtH1G8ovu4quYB/Ote1mD1CQFaPGfkEvjQFQyHNvGzv/twsd5qiv1DE2hiMcB5k5ldW+cH79AxAiC9jUwxzYSUe2FuTytKYxoMlJfu3L3fVuLqu4Mk/NsTEK9Hyzl9b3qxf7nDCIaPBQDzuf4aHfzUTWeQMImztJL+ao5tKQkDb7TLB+EvBzSktBqHVDxQoCmBibsF6MYWlgO/o/PJTmtZorw/e/ll/F0U/Tc0DX3YDDOizucr/vJHil6eHM5XYw6Of52HCn1SIJbuKhMT4zYIgOOGR7Y7smVNu+Ge2bXEkXGSKBikrqCEmNKo6PF8yuS9dudr9UJ5Sow75+uI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I wasn't actually able to reproduce this deadlock, but i was able to
confirm the dangerous ordering in a contrived test at least.  Were you
able to produce the deadlock yourself?

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory



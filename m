Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB96E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwn0izVE
Received: by kanga.kvack.org (Postfix)
	id 049AE6B05B2; Thu,  3 Dec 2026 06:37:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3CD46B05B6; Thu,  3 Dec 2026 06:37:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E03C86B05B7; Thu,  3 Dec 2026 06:37:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D2676B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:37:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE4461605E4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:37:51 +0000 (UTC)
X-FDA: 85502472342.14.A138D2E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 27F85100013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:37:50 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uwn0izVE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297870;
	b=aaRZdG6643j2w3SHxmquIfKrmfOefnvx1XdhuHkmo30XeK2Zaas+4TMBGDj/gHWumK3jIi
	vjR7ixJqpn1WyVAxRq+MRnr+i8x4D+YfGQrCBdcf4/r7QPbHEAaDIxaQDS0G8zxSDj9Kbq
	dgQ6HcXHt1u5E1eyCGB+7HHluhPIT2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297870;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hi8kyZfs/dUNENWDIhj5/mayjF9Z6YKqcD5EBJcLNVI=;
	b=aWZBidAR/skuFqoeQrktWlwxX+Sz0lYA7ZoihqhmiH2eix7UWsYbV+PBbU8bY95rXbKCYm
	WNNdiw7BrBKDlWcKwrUG7GJbxy52rCb/7ZgNLlnFj2CW88B/tGKU3Ux7s0fb2oBX66tHMJ
	jsm+9x127B+KEbNCurjs/aX5R2tfmsk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uwn0izVE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8069D61B77;
	Thu,  3 Dec 2026 11:37:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC6B1F00893;
	Thu,  3 Dec 2026 11:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297869;
	bh=hi8kyZfs/dUNENWDIhj5/mayjF9Z6YKqcD5EBJcLNVI=;
	h=From:Subject:Date:To:Cc;
	b=Uwn0izVEUlPZtj5Qzyu9nd2Qwk7j0SJCWsVnTniNAyDnhVOcaYEFW9+fw9yzL8sA+
	 Qz+Tel68vxfMigwL4xeiSbRPsYrHcf3Yf3P77I56R446ZxJ41o3QEoHp08abCoG51g
	 sD4J/MQ3cWEtzJToh3fnIJib0U3AWO3uYuWrevsW2WTeDtjRUAVE+Ggm2XFxiis0YU
	 6MJLITlHQjh5lckreSaUu+stWysWuzm7gUk6M+oU7Jz5noc4h7k7XH6R0+ypBRY5DA
	 WBuhb8rX1HA8J+IW861JvOKdoeiYCV7Ca9o8987T1422hnQ/9D4Aa1GLHvi+Pr2it8
	 zIr7/7OWq/xOg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH v2 00/35] mm/hugetlb: various fixes (2)
Date: Thu, 03 Dec 2026 12:37:23 +0100
Message-Id: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2WNywqDMBBFfyXM2hQzGJWs+h9FxMfEpBVTEpUWy
 b+XWLrq8nIO5x4QyFsKoNgBnnYbrFtAMcwYDKZbJuJ2BMUAcyyFwJybbaJ17lttXxRa5FgWUg6
 yLnRBkDF4ejoRKHZrvjts/Z2GNWWSYWxYnX+fl7tI3q8u/+q74Dkfe6z0iLoSXX19kF9ovjg/Q
 RNj/ACg0F/wwQAAAA==
X-Change-ID: 20261120-hugetlb_fixes_2-26455c584f4e
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8621; i=david@kernel.org;
 h=from:subject:message-id; bh=fXpciEDSYQ3SScQxH3pCGmXMwLjFGQu5GhPPBLPgz/Q=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQyqeTntZZ5HWFNe1xOVQxATjK8WzvRN73N6wym+MP
 CW1eeqqjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACbSG8PwP7Rtya2NcRen3rJr
 Fw724Zybt/HEN7U/9drRh3z9zdc+e83IsH9+aKAUU7BIm+udBxPispk6auvipQ3PVR3cHs3G6CL
 ADgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: nh5796kjm6wkqxoenxemtoobed3kpjxi
X-Rspamd-Queue-Id: 27F85100013
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796297870-507436
X-HE-Meta: U2FsdGVkX18rEi/OPbi5/nQGcyZSaZev8/INafnEe1HN5sEBpZVZD5fau3pQiEa/g1eQL9WEhR41GDl6Bvmilf/3l3gSu/fN6FslD3UWQGKRtdlAor8gO4LtD/pe+wlUI0kVwlPAOz7+QlBKHMeNo7SlJ7VkI0dMBJUwvVRFRkmpoeXmt8uPKHA+3W5YOWzrLFoopjH/qu5YHmfOT7FlHuKeNwN54jZX6zx43phgW+ewtTNlyFlSWbcJCSxpASQjfILHYLyOoYCJ2twY98pr07yCvECYXvvsb06bPLrSuaV8zeFtQ4r0pI92tUFrsVDPSmidvZI2OoY7Zx3a2Pwn15tdF2yWvubcFlvYhQ27zoJ4K0RR4RkGbqhosWoRAG4Vx9p7h9cFSxq1cDHfZucO/MU/UhowaeWcKflQkiLgVBtqzYsGXRMKRkjpjpjtdKg7tXas4KeN/uyHAVE72wrKMo3yZu7QBzktnNbyPiSSpZo80XN35a0fjHAG39rL9BazfDvCTMfDecN2D3txUrPYUF2Rc4cJOHUT10b8v3T6BBDlyrNHPBP8zz8gA9mIRf09r3N+0hpDFce9XxlNIhUpg7bnpXX3Z8eBNoya7HWYFfUn821yI9IhwdkW/EaZU1X6YkieSNVS56krEaCnGvsEuCmUIeAZbJ8K4TY8nKnQOVR2IbHrtQ6YYzbuHkCw0MypdPht7V1kQMux78KrmctDk3rSke21tEh/AkY6BEY8OMImog5fHq+DHbVIrvHqvhM/Ulb/3L1OpcyV4GyOdCRi41Yeb7BlwSJnvmf6b3h0RJmtftS5bQs3xiTvyWrAQsq+96LRHArrq2Jthl8mVFNAVJb2gGwfxXRFIYyJcOoneyfcUKlAvPqd4nIKh/k84UwcCX2N+h57WPNfgt8qw8gWd8brvVbUD24rCyabS/iOVQFQImL7zb5972j31KjG5RIc+yW4VeOvLDZJIjRFdt/
 g910JBAh
 w1M4IEJerkFK68NTVhUFtX7C0kYJq7fzBIAXCm6GYcwkdf5nyfTpGHvFKA/LH3wTlfgMSKz+LU+a190d76Qg4vC8ur5KgvPE6sJgpq+tW/Kld6QL25uYV6Mg7to9ni/aFmloGn7Lj8cu1+qBB4VWMGxOab+ZYgI0YZjrEbT1/H6YYpWmqwZMxQtg40f4Yh58TqptcZFfMq8tBlLZzxZyFSbmCzprogBryqTg2Nm2xbmgiyJq0FIGMvEjA5fWLns/c0LuiojQm4s9tLqWafg8LFUchg0V/+b2Typ+/L7K/iIaNNqqbPa//bX8TPsIBOrOu+gxc+B1qMczK+P+Ja5SRYlIcRfV7VyPUR+eqJ9LU2YswzwpqZ3ld6RV/THmy3ZKmwvpawCveOwkcQRi8xWhclyqwY1tClk7EDUAHWuZEaa62UZiJAEozd4at6SagOlXY5U/mL4jEXebDYvYT61sqxNfvYnKKDyCbBhaXwc1ZvwGxrFb64p1RVFDqczcbOlnXdrDM6mk9f/LtQe8OtCuBXx3ptkuy1PcYNB39GNaYHeRnRbNtAbENmfyWkzJuGcJWOdQbCLZPIVvpAc4zqSTIZoJExuf9h49Gvg5s0pCYMxehYoOPc0H1Ni3IrfGJGrhUDlF8hNuYehs3jlqRquaRAqJs8vlRqHfBwAk4PlECO2YgBQPlqucz+dIjIlsr0s3B4JBf6FrLP+Owa2ZpNqM2Sy64/NkcWjgpA/aOG1FOGhvU5x7XsirywMgov7wdRHDyDsn1ZUOeoHvk0WArhbtpcJRT1mavNnH88fHzyU6QrVuECvON1ivyR5T65RMV1j1dpTSLh171fxUJQj/r4FFs5zJJ15BPM2idoarXrdUUktYGNyKabMjrRNLIdQBJpWSRUVPiFmCwkOO8nQMxMpk7iH6g5YmCa2T2+G1oRz00Q3UcPH56rlS0ORSUNIt+WGb58U+6s+o1IfvhwvK8AhlyqS7uXh7F
 ojsDWDOH
 5/8y42c6wz2LB8s+RtDxic/YWCjPCN2j6vosfgf3w0unUu1JT2UoeuLxG4JQpPr2UgWuc6RptdHGEOpKb04hjsSJCsmP0MCPGKX1PgA500MKJZV8YDtley/0g4Px15MrbvZ9zio7pP0w7IS53Gi/Vx7dk2kQvMMyxjNiqdhfljUCGKO2BMEA3mPyLI2EGtttktDCKjcdwYwIcFtHrqpKFj+EndUFhxDV95rtRmv8rvETooKqCr3xInjIbYo+pW5gaMZvFJjr+OG5PG+2we911h/9i3/poIsK+3XQYDzW5tO7Wt6nyJ0asxUt3u0v8d3olRPngH4oKWfBhYKv49PqztDC+WNazMcpXayJcV8LhhRgSN37WPX/C9fQfvTkj8zKx1ksg2QOBsntBCKfP9xGoLDtagDb9E7Zsi6M8zGQ4c4IpG5ideeA3dNx0BARyw2iEC8gP55hUikSYcZRHXHclfPhOLxEdsTYKkmdAOQHeLfOkV4GRKATtJVnPmlZlFno/HLf7U9QCtd8Q9T2Aa+cKjwm8vxwmPkHUU4SXnjpJ6gFqNTI/JEd1k5ooBXkW6i7X/9igC3ivInla7qAmHZVTzmBvsYqD0NllgXHqc9avoe+15lHaXUHEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this is v2 with a bunch more fixes, which I didn't want to send separately
to not cause a mess on the list. Most of the new ones are from Sashiko
reports, and some found while working on them. Chris reported two more.

This is likely the last hugetlb fixes series I'll be sending; I'll
delegate from now on :)

I was able to reproduce and test most of them.

Based on the same base as v1.

 - Patch #1: hotfix for v7.4 (already in mm-hotfixes-stable)
 - Patch #2 - #6: reservation handling fixes
 - Patch #7 - #11: folio allocation and freeing fixes
 - Patch #12 - #13: userfaultfd and soft-dirty fixes
 - Patch #14 - #25: truncation, hole punching, fallocate() and inode fixes
 - Patch #26 - #30: PMD table sharing and VMA lock fixes
 - Patch #31 - #33: accounting fixes
 - Patch #34: a hugetlb cgroup fix
 - Patch #35: a cleanup / hardening patch

I un-RFCed #34 and dropped the controversial VMA-lock optimization fix.

Nothing here is urgent. A lot are low-priority issues, but we might just
fix them in bulk instead of getting random fixes for these things
upstream.

---
Changes in v2:
- Collected tags (thanks!).
- Dropped "mm/hugetlb: use the VMA lock to stabilize flags for PMD sharing".
- "mm/hugetlb_cgroup: charge faults to mm->owner"
  - Dropped the RFC label.
  - Fall back to current->mm like memcg, and also charge reservations to
    the mm of the VMA.
- Minor patch description fixups.
- Added new fixes:
  - "mm/hugetlb: restore the reservation if vma_needs_reservation() fails"
  - "mm/hugetlb: restore the reservation when racing with another reservation"
  - "mm/hugetlb: return the reservation to the subpool on error"
  - "mm/hugetlb: report reservations that we actually added from
     hugetlb_reserve_pages()"
  - "mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking"
  - "mm/hugetlb: wait for deferred frees before failing an allocation"
  - "mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it"
  - "hugetlbfs: fix integer overflow when punching holes"
  - "hugetlbfs: don't overflow the pseudo VMA address in fallocate()"
  - "hugetlbfs: don't overflow the end of the unmap range on 32-bit"
  - "hugetlbfs: don't skip private VMAs when unmapping on truncation"
  - "mm/hugetlb: serialize private faults with truncation"
  - "mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON"
  - "hugetlbfs: zero all hugetlbfs-specific fields of new inodes"
  - "mm/rmap: don't fail unmapping hugetlb folios from private VMAs"
- Reordered the patches by topic.
- Link to v1: https://patch.msgid.link/20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org

To: Muchun Song <muchun.song@linux.dev>
To: Oscar Salvador <osalvador@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
To: Hongfu Li <lihongfu@kylinos.cn>
To: Jinmeng Zhou <jinmengzhou22@gmail.com>
To: Mina Almasry <almasrymina@google.com>
To: Davidlohr Bueso <dave@stgolabs.net>
To: Naoya Horiguchi <nao.horiguchi@gmail.com>
To: "Liam R. Howlett" <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Vivek Kasireddy <vivek.kasireddy@intel.com>
To: Mel Gorman <mgorman@suse.de>
To: Hugh Dickins <hughd@google.com>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
To: Dave Airlie <airlied@redhat.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Andy Whitcroft <apw@canonical.com>
To: Roman Gushchin <roman.gushchin@linux.dev>
To: Barry Song <baohua@kernel.org>
To: Andrea Arcangeli <aarcange@redhat.com>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
To: Pedro Falcato <pfalcato@suse.de>
To: Jann Horn <jannh@google.com>
To: Guillaume Morin <guillaume@morinfr.org>
To: Yang Shi <shy828301@gmail.com>
To: James Houghton <jthoughton@google.com>
To: Rik van Riel <riel@surriel.com>
To: Harry Yoo <harry@kernel.org>
To: Lance Yang <lance.yang@linux.dev>
To: Axel Rasmussen <axelrasmussen@google.com>
To: Peter Xu <peterx@redhat.com>
To: Sasha Levin <sashal@kernel.org>
To: Kiryl Shutsemau <kas@kernel.org>
To: Christian Brauner <brauner@kernel.org>
To: "Steven Rostedt (Google)" <rostedt@goodmis.org>
To: Hongbo Li <lihongbo22@huawei.com>
To: Gregory Price <gourry@gourry.net>
To: Zi Yan <ziy@nvidia.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Rakie Kim <rakie.kim@sk.com>
To: Ying Huang <ying.huang@linux.alibaba.com>
To: Matthew Brost <matthew.brost@intel.com>
To: Byungchul Park <byungchul@sk.com>
To: Alistair Popple <apopple@nvidia.com>
To: Andi Kleen <ak@linux.intel.com>
To: David Rientjes <rientjes@google.com>
To: Joern Engel <joern@lazybastard.org>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-doc@vger.kernel.org
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>

---
Chris Mason (8):
      mm/hugetlb: fix truncated copy result in UFFDIO_COPY
      hugetlbfs: fix deadlock between hole punching and memory failure
      hugetlbfs: recheck the vma range after the lock wait
      mm/hugetlb: don't zap non-present entries when unmapping a folio
      hugetlbfs: seal SHM_HUGETLB files against growth
      mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails
      mm/hugetlb_cgroup: track in-use folios per cgroup
      mm/hugetlb: resolve protnone faults without a uffd bit

David Hildenbrand (Arm) (27):
      mm/hugetlb: charge the copy made at fork to the parent
      mm/hugetlb: restore the reservation if vma_needs_reservation() fails
      mm/hugetlb: restore the reservation when racing with another reservation
      mm/hugetlb: return the reservation to the subpool on error
      mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
      mm/hugetlb: keep HPAGE_RESV_UNMAPPED when forking
      mm/hugetlb: always mark new page cache folios migratable
      mm/memfd: mark new hugetlb folios migratable
      mm/hugetlb: free surplus folios of other nodes on free
      mm/hugetlb: wait for deferred frees before failing an allocation
      mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
      fs/proc/task_mmu: don't clear VM_SOFTDIRTY on hugetlb VMAs
      hugetlbfs: fix integer overflow when punching holes
      hugetlbfs: don't zero poisoned pages in a hole punch
      hugetlbfs: don't overflow the pseudo VMA address in fallocate()
      hugetlbfs: don't overflow the end of the unmap range on 32-bit
      hugetlbfs: don't skip private VMAs when unmapping on truncation
      mm/hugetlb: serialize private faults with truncation
      mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
      hugetlbfs: zero all hugetlbfs-specific fields of new inodes
      mm/rmap: don't fail unmapping hugetlb folios from private VMAs
      mm/hugetlb: only check PMD table sharing for PMD-sized folios
      mm/migrate: check hugetlb PMD sharing in move_pages()
      mm/hugetlb: don't share page tables of a VMA during mprotect()
      mm/hugetlb: count migration entries at fork and unmap
      mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
      mm/hugetlb_cgroup: charge faults to mm->owner

 Documentation/filesystems/proc.rst    |   3 +-
 Documentation/mm/hugetlbfs_reserv.rst |   4 +-
 fs/hugetlbfs/inode.c                  |  64 ++++---
 fs/proc/task_mmu.c                    |   9 +-
 include/linux/hugetlb.h               |  22 ++-
 include/linux/hugetlb_cgroup.h        |  30 +++-
 include/linux/leafops.h               |  11 ++
 mm/hugetlb.c                          | 330 +++++++++++++++++++++++-----------
 mm/hugetlb_cgroup.c                   |  66 ++++---
 mm/hugetlb_cma.c                      |   1 +
 mm/memfd.c                            |   1 +
 mm/mempolicy.c                        |   2 +-
 mm/migrate.c                          |  23 ++-
 mm/rmap.c                             |  12 +-
 mm/vma.c                              |   2 +-
 tools/testing/vma/include/stubs.h     |   3 +-
 16 files changed, 389 insertions(+), 194 deletions(-)
---
base-commit: c8117bff684306f5c1f959d055cc2b24dd67b1eb
change-id: 20261120-hugetlb_fixes_2-26455c584f4e

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>



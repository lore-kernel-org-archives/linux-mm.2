Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C618606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/Zpwey2
Received: by kanga.kvack.org (Postfix)
	id 2E6356B05BC; Mon, 14 Dec 2026 15:16:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2977F6B05C0; Mon, 14 Dec 2026 15:16:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1ACF96B05C1; Mon, 14 Dec 2026 15:16:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EE3556B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:16:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 84A5280539
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:47 +0000 (UTC)
X-FDA: 85543696854.25.F819CCF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2DC42C0008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:16:44 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="C/Zpwey2";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279404;
	b=N1Dvdm6BJlnI6eaR58/cc4abWWdaXKyGzNhSHplduwMjcboBk1J5lW2sUihlsJTUkQ8/n8
	iVDUaATfMiEx/PSbUIvNR/2Dns6+XbzN4X/l6fus1wHvefNezqPtNF5MShGRPpCaDNqdRM
	t2XwQk4I1KSy+ueEKEUxV5b0OpNy1pk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=DM7oSQ972kX/tr3DUEK1z/i1wyrRM17J+9cA2d9tk2g=;
	b=UbNCSATaOmMAEuCnevY8lrP7o0TIXIOq5F+m5AeNpkaBS83Iu/yQ9ruVG1QSKPrPaq5wZl
	aAd4jdJaBdWFnLstW0v7WpkyKGJ8K15RWpzYagv0/jM1OQY64l2Ns8oiU60n7JeaK7cBch
	pqYkiMmRJzvCU0D5CRDJxH2QO70R0XQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="C/Zpwey2";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2643612B4;
	Mon, 14 Dec 2026 20:16:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35311F00936;
	Mon, 14 Dec 2026 20:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279403;
	bh=DM7oSQ972kX/tr3DUEK1z/i1wyrRM17J+9cA2d9tk2g=;
	h=From:Subject:Date:To:Cc;
	b=C/Zpwey283xTIyeE0IoC0IlfEqaxrcjE5jYFw1G673MJWgyrC7ut4tULTJMihV/pt
	 8J0OWe+b9o3TKfGh5bjHOaOMQAMivu0C+ssq9Ga4QYhl+sjHFa6XWqxkM/FWP3oEgG
	 tat5HjeSHX2SlSCD1acechVP+m2+6iJNW6gxp7O83ZRiQHtvBClBVZm5G1IzuJIHWj
	 e3HPSoMn7SntwojwdUSeDENY1vzmb3/PJS+XamKMAi0erhUpVV90d5lLV4wRr/VyU/
	 UuzTHPW04vAHngcLR0omzE/2ss0pHx3K8dNOcsmFf+0SFzir88lrjs7KnlzXKdO/zH
	 ZWz47uoehczuQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 0/3] mm/hugetlb: fix truncation of private mappings
Date: Mon, 14 Dec 2026 21:16:31 +0100
Message-Id: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrDIBAAwK8se46gpkjqV0oJajbJlmKDrqEQ8
 vfS9jiXObBSYaro4cBCO1d+ZfRgOsC0hryQ4gk9oNXWGasHtbaF5BnHrfAehEYpLacgpPR8MUO
 0/XVyDjvArdDM7199u/9dW3xQku+H5/kB4GN0nnwAAAA=
X-Change-ID: 20261208-hugetlb_private_truncate-0f418b239d66
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 David Carlier <devnexen@gmail.com>, Jin Huang <studyjinhuang@gmail.com>, 
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066; i=david@kernel.org;
 h=from:subject:message-id; bh=dOQ42lTEWqYPAfd+6IRtxVbNyehT91brJXDyHjH4eM4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIV/JZeyZfhWbSEvXdCtnW08TOHP80eem+3xwjo3OiU/
 iDgqjy/o5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIlI7GRkeFN7Xt/DzGZHfEZt
 iODVNx+nPph1MT78ZGmDq4RZ2bEuM4Z/qrc6DTmKfhgEbBVPu/0/qGUek/r3sBcqdxOmX9pvlyf
 MAAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: yr8czyszgeo16wywz94equrw917jhais
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2DC42C0008
X-HE-Tag: 1797279404-49774
X-HE-Meta: U2FsdGVkX18Ql37PNGgQBbzqdeqATilNuYQUBPDe0xdQeRUupHM06bibFp3WGXnTKic9LXZ1FDolLqUWdzaH2Vaohh648A+L0NO2UU56ThB5YtzhktILqsCr6M7Fr/05c2g3FLH5E2lB5TAa8hjOHiopdB1LMMFe7sv7K0G+pLd3FbxKHs9SrpF+XKzx3rJl0SAvI14EvbAhNDEHQiAZkC7jw0QCnpXU+kshVJ9ZfAw9Amghx+UeDYKmYV+0Wc0U3V/rDClbSm8o7HQ8qTamOkCE5oOibDbCN2VTPgTwfjCWLuDCp8yoUA+66oiBXDViFFeCOdaUnTrvs/sJ1GChWXGUB9MSX5Imdje8rmi7sz70OJUTpX8aQTf27rrTBlRwgtJ5Hj837kc6gzLXqkP0goaYW1iTWPRUceZXlFa+tcO6ZcyUA5HQS+06KV6SMMetwVHvd1NjizhrssHbKrrv75W0G8Ow1i0svUFEbInn4fsOdgVCrPclLjhepz7R/RSGMfPUR8OQNdJc1IhM7t9CDjgTJt0nD1gHs9tH89Py4nFUOTYWMP3BxFyfMJcDrjc+wP1HNdSYXj+Y4S4eu7Kw/8EHaidNEjjFNPCKbue5na9XSvY+5IS6i9K7+Q4VEPdXE8s74OvcSTx6YTmq0r21K726TmkuL043/d8ZCB/2NaLC306+qvzy4fOa6kPKaGnbm9OcE1hGuSl0HyV1z/FtQWBxZRgPPTCK37VJyrn4pLFXFJXTvQrWajMDJmjIanUp/gdfsraxQiVVVN0Gx5rLqa9h3BYiay2F+oYMGqtbafM8Q9oTSTrYzMJSKZFmrWR9vbsx1xp4yfCyRgTtN4w0xQrB8g61ezse/YcnOLTJleC10nJ02LWqXA5zmkReMeMJhKpIf5ezwF5PDKmuBg53SXA/hWkHFpRfAqEmF/kE6S/WNcA6vdRh6JZVeYViCcFsUWkF98xZW/xAJAnjCah
 dRJU2aTH
 gZz1ohm/Ejt0yvpcHoNIQAEaWTOsRoGJks6ekImDLCPD3mZifMN6qA64PjWAKi1s9+ADvr7B1ek54rGPUz5iKVO84xU2ouLnCs4GJS66usk+bhiedOv4kwjweF+APnAWi2LBiS6jJ29coA9wbeYnRnD8EwjQflFqGq/5yKxEhsRMrmIvZ1082eS6F7dQr48ESzNvMXuWEF5Q192c0/R1Wxi6C+m4SHRKPdyO2GxLwTapMBGkiYxVW6H7MAK0ZCum8B2gfQGpluePLw1mBOmVPXVMpu7kX5t949l6kH+9oUPHhe9ih6tvkUFjeI6mExWO77jlTmt3ZqDNNyRRoI/4PAufugLDOik2GvQdrQr4kB1zXOtagHoQkfVVfzpDnQg5snVj1HxKnuyVZlTrIJWnmYH1Q9yAi0qWP1HLM8/nrQwU6Q78CvYqwaUQdNmjvWRx9ua2roKeepW/0sAle8uQgCT44EHYzT22H+NsOqYPbLt++WzI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

truncating a hugetlb file can leave folios mapped beyond EOF in MAP_PRIVATE
mappings: faults and UFFDIO_CONTINUE can race with truncation and map
folios after truncation unmapped the range, and truncation can skip
private VMAs if their VMA lock is contended. Further, faults and
UFFDIO_CONTINUE map page cache folios beyond EOF that fallocate() left
behind.

Let's fix it by serializing faults in private mappings with truncation
through the invalidate lock that we recently enabled for hugetlb, no
longer skipping private VMAs, and by checking EOF for page cache folios.

This is reworked patch #21 and #22 from my "mm/hugetlb: various fixes (2)"
series [1], which I dropped from v3 to rework them based on the
invalidate lock.

This series supersedes Jin's "hugetlbfs: unmap private CoW copies that
race with truncation" [2], which unmapped the range a second time after
removing the page cache folios. With my proposed changes, we don't need the
second unmap.

After staring at the whole thing for way too long, I threw AI review and
tests at it, but I am sure something is still off. This stuff is just too
complicated ...

I don't think we want to CC stable any of these.

[1] https://lore.kernel.org/r/20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org
[2] https://lore.kernel.org/r/20261208144146.611017-1-studyjinhuang@gmail.com

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
David Hildenbrand (Arm) (3):
      mm/hugetlb: serialize private faults with truncation
      hugetlbfs: don't skip private VMAs when unmapping on truncation
      mm/hugetlb: don't map page cache folios beyond EOF

 fs/hugetlbfs/inode.c | 41 +++++++++++++----------
 mm/hugetlb.c         | 94 +++++++++++++++++++++++++++++++++++++---------------
 mm/rmap.c            |  5 ++-
 3 files changed, 94 insertions(+), 46 deletions(-)
---
base-commit: 06d5d02207fc94884d7412056f4ae1e685d0d886
change-id: 20261208-hugetlb_private_truncate-0f418b239d66

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>



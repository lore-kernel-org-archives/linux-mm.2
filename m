Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36C02606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaPz5Uij
Received: by kanga.kvack.org (Postfix)
	id 0F1966B00EF; Mon, 14 Dec 2026 05:13:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A3926B05B1; Mon, 14 Dec 2026 05:13:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED35D6B05B2; Mon, 14 Dec 2026 05:13:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C6B146B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:13:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EE4C01C445B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:13:39 +0000 (UTC)
X-FDA: 85542176958.29.0004D9A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3C6F7100018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:13:34 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IaPz5Uij;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243214;
	b=jzhpoE1lBw7Bws+euO1rZBhmCq8W8M4ULVDUZ6AlQgpgIa5QWcv2TkLR4BqdhEls1Y2KdO
	rqB6R+cB5mvU7fgk13/CVBLCBJGC7ViPwy3dmW+Y87ZZVik5fYNurxwM/ZnvylYMm5rDjX
	0cnI0lsNmABvX3gkPQKAiIByOZ2rPiI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243214;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=OM1kImXx5MMEXR1VpqvIFu/6F2FXgr3kTGsnG2OfVo8=;
	b=ZiZmdg8bbvLZIytp7Z+l8+CkklRffCHVUrGd6mu509hyuq/a/GTBCOs/SoVq9VWQCmpifq
	BUGDloknGmT8+h252VRwhpvlIA9atBCAEqTdgc3Cik1awqwRAI7U2lI5/1AW91R2KZjCxp
	L0Sly+6638fEhbaKChb9atUK90J0Tyw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IaPz5Uij;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EF0B61FE8;
	Mon, 14 Dec 2026 10:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B67C1F01563;
	Mon, 14 Dec 2026 10:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243213;
	bh=OM1kImXx5MMEXR1VpqvIFu/6F2FXgr3kTGsnG2OfVo8=;
	h=From:Subject:Date:To:Cc;
	b=IaPz5UijvtZyojjz4Hdhqe58WU23pM3olk5GMUApYFQuU6n8kpvpTVPDH1naFLMb8
	 JHqCb3sCM0R5cOusc75zKbGUCRzW+j6qL6V0kH+2hW2C0lAcgnbb13dgZu7ehHrcFY
	 I8r6HPzUl+KuFywLBCpbCr8UaSSX0sTirI1UqlAW/VyS+BnGGdJU5qjFrLrxhFkRhi
	 94h2V87RdQqgKhYPBa1dpe/K5W2gYZQdgBoMKS4q8I9kwrxWd6Ee8CqWcC+UnKv0AO
	 trmnEBEpDyOnXMyNNbLY2XnsjfLNwO8NLpkZY0QV5EK38Myzm8uDR0K6/3LsHZQERh
	 G7kw3ggeZOnjw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH v2 00/13] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Date: Mon, 14 Dec 2026 10:13:08 +0000
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2bMdCKorLiHYdGUESZCIS02G
 sLdjZzA7V/8t0GSqJKgNhtEyZp0DlAbLgz4wYVeUDuoDTBxZZks+lFceC2owflVs+A04eQ0rE6
 DxITnW0lX5q7srIXCwBLloe9DuLeFgUHTOsfPAWb7q/+/s0VCx+QvlaWKSJqnxCDjaY49tPu+f
 wHRqUqRzwAAAA==
X-Change-ID: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Roman Gushchin <roman@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2776; i=ljs@kernel.org;
 h=from:subject:message-id; bh=LWgAamoKx/KwpzM9GEnL1+9xwlFRm/OD9JOhwgq8Jro=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9plPmUykfCKS9ijmzrnYPKKyM1Zr2/4KIp3/JDva
 Cs6U5raUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgIl0RzL8FawTUdrH+r03dvlk
 0RN8IRYMM5gy7l5kZimSPr6+Nk7oMSPD69C3LwWWmhUemMP/zPPMfPGVyRxRTdVLYzU8LhyoO1H
 JBgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: jd1ibdcb8br1bj941o1wa3acsus1mz3k
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3C6F7100018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797243214-995748
X-HE-Meta: U2FsdGVkX1/NUw6RUJrg7zxk/2Gn3I3HEeplVqiwopCig/CRQaZGZvSIkcsfcg8lTFBPJLPWeZ8qvEXpU8RyDOrC8Za+0a4hcpx26p8KXDRSoaZP93jKvMupImMtVNBC51Epqt11W4jI+O++h1n8IajGIej+V3/YR+YEFXCP4UiooysztgcoOUFe4ZFVthtuPi0i6xxrgCdr3L2X339XDHqFl0v0DBewXaCkuTwRfYGlgjKBSOIqq6W9RnF1Oj0q07IQFFk2UtJfTthFYPr3BwWt7YiP0nR7KIrS5kQo4aRDUSD9473xiVhhbxoHDouyEFM3SSEE5OqaJfXcldIrc40IuSkacquS9zwX4tO8H6tg6MWXA/bSr3AG8Xt2KLbKJY8bfrlM/qwiDDDgoveXzzedDPrGWhWf41vgMPyZlKmBiS1ab7FBCUn8+AyBF9RoiIAGdqA7/AhwpsVywcNTTb5nqb6nYmyqmDOmsSyrOLSgmNANj2x+GXajfjq90OskTzXO0z+5xmahPdZDI8xQ72pFIHb9Z6EQD9q6H7l1dOJtXsY74JoG4NJVYcMk1XowQ1VP9//oLC7uaqv22tbMK0lTWJkRyAe3hhgKsAVGjZQTPdG+ndXnpcrYRf8k2Gmd2bG+N543+78cHA8NNASE0e7FcnXJBFhWxrnVvShR+WucWfFJwJY+CEIjeW7+vLX6L6jdO5ocZLxbpY0bm8LakXGN5eon3rxJvMnqq5Z7v7tKMrZGhWdhVVNsOiORyYAM8l+zLMJh2rp/tlcQA24iQsg8LWfaLTe6w6dwtSICAXP+ZmpQ6EXLyvvkBHgWdNzk3vDxXniHU34T9KxZ7iHJ/UHOIWkB7B/A+XdSpnYIXv/Kl7csxIMFhBVxjiHTZLT3xb7yvDBhYcNPYt4J24bts8PrTRvFJo1uBvlTyGjSBb36FERTp86fh8tDUyQ0FmT0J24/h/hwnfIHZUvN0bI
 /Zg4Ee2J
 ld3mOEMDW823vFRV1SQiwZDn8yhW/9j3hXXPtQDz+nSEPVZkrmQ8uTt5iskLFwPBf/us7LcffFYmRVam8aARy4EBaWkqjCOB5DvOccT7iDO+e0TPvslZvCjBcDpymcY5MzlRZz5RVKUjVk6P33VHBh7YVW7ldSIHA9Jvtbpu4FeecABNGytLt/jswnQcwgRiwKlCAstBq6EjlkhTZ1XMUZYKCe1gjmNkmbSdLRrZOW83XNmdiZ66eVlGaB2RAPwaiiKk9sbBk6LhmH9C9A5PiyceTOCqGpzwmVTGEuK694AeRrGQRTdkntUBqjiKKBifOethHu2XkoLH/3/ujs8taoqq5X8xUmJLTT5kTPyowVht9CMXTWt2Q+sVUg/CaNh8yGx7O+gh05osJ/SYq3vKZZK1PXU7F5q90W+c4TfuAffd0nuQuenusJnnrlxVaSa7SfrzSZEqbv06LiHE8Sdy9CN/tR1JVrZMT3aKLo2e6wvhlFg2hnxATAhukN8UhJA/cNDB2PKeztp9HVLCkMDpIGh2uZRtmPw14tcl7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mm has moved to a proactive model of maintainership, and as such,
MAINTAINERS needs to reflect those who are actively engaged in
maintainership and review upstream.

This series removes maintainers and reviewers from mm entries in which they
have not been active over the past year.

Activity is measured as replies on linux-mm to other people's patches which
touch the files listed in each entry, excluding replies to one's own work.

Everybody removed accounted for less than 0.5% of those replies, and only
entries which saw at least 100 series were considered.

The misc section was excluded, as this is a catch-all for stuff that
doesn't fit elsewhere.

Removals are per-entry, and a number of those removed remain active
elsewhere in mm.

This is no comment whatsoever on anybody's past contributions - it is
simply a bookkeeping exercise so the entries reflect those who are actively
engaged in the community.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags.
* Changed the measure to consider the past year only, dropping the 6 month
  front-loading.
* Dropped what was 2/17, 13/17 + 15/17 as this measure excludes it.
* Dropped what was 16/17 as the mm misc entry is a catch-all and thus not
  meaningful to measure in this way.
* Updated 1/13 (was 1/17) to add Tejun to CREDITS and to update Christoph's
  entry there, as per Roman.
* Updated 4/13 (was 5/17), 5/13 (was 6/17) and 13/13 (was 17/17) to
  reflect changes based on measuring this way.
* Updated 11/13 (was 12/17) and 12/13 (was 14/17) to drop the 6 month
  figures from the commit messages.
* Clarified methodology.

v1:
https://lore.kernel.org/r/20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org

---
Lorenzo Stoakes (ARM) (13):
      MAINTAINERS: remove inactive per-cpu maintainers
      MAINTAINERS: remove inactive memory failure reviewer
      MAINTAINERS: remove inactive GUP reviewers
      MAINTAINERS: remove inactive migration reviewers
      MAINTAINERS: remove inactive MGLRU reviewers
      MAINTAINERS: remove inactive swap reviewer
      MAINTAINERS: remove inactive KSM reviewer
      MAINTAINERS: remove inactive slab reviewers
      MAINTAINERS: remove inactive zswap reviewer
      MAINTAINERS: remove inactive KHO reviewer
      MAINTAINERS: remove inactive THP reviewers
      MAINTAINERS: remove inactive VMA reviewers
      MAINTAINERS: remove inactive rmap reviewer

 CREDITS     |  5 +++++
 MAINTAINERS | 21 ---------------------
 2 files changed, 5 insertions(+), 21 deletions(-)
---
base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>



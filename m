Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14F90606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KhiXoMh8
Received: by kanga.kvack.org (Postfix)
	id C840B6B05B0; Mon, 21 Dec 2026 06:56:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5C006B05B7; Mon, 21 Dec 2026 06:56:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B98E46B05B8; Mon, 21 Dec 2026 06:56:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 843526B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:56:05 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 05399A1419
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:05 +0000 (UTC)
X-FDA: 85567836690.25.0FE2FA8
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	by imf20.hostedemail.com (Postfix) with ESMTP id CD3C21C000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=KhiXoMh8;
	spf=pass (imf20.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854163;
	b=jjBWOAgVyhY9l+PX9Apb5d81bX+lj5ntYPyudUxQ3isfvrIU0fpVNArqkug5NKXihk6rz/
	GnRFu8ReIlYhr/sy5Cu2zyW8K0RDpqUo3YkZF0EaRJm7clbNgbUtY0s8bCS5xlqCezXEZD
	j9kErCb0LEi6JJsjpicXrHy/E+mEiyo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854163;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=z7R/x3obZheX6No5YlHHGJmKCFIfKWyQvFZ/JEk/pSw=;
	b=UgkbqgThK/1I/BaLUQIM+Do7Htd24YyL76lrHWjgSvyvexAI+Q6TtpJE1jcoT9dnnFyByX
	GfKN1CvkCBgG7pnw7XR3fGxAIUt4sYukOUnQ2O6XVynRpGWgQrsZrZjTbPqaX150cfCs9y
	OnY9arAOi9PaNosT5dd9mxZs63v7a20=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=KhiXoMh8;
	spf=pass (imf20.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 52.13.214.179 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854162; x=1829390162;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=z7R/x3obZheX6No5YlHHGJmKCFIfKWyQvFZ/JEk/pSw=;
  b=KhiXoMh8j/AyjnZ6XyTgKcRoc5Lt5hPusIpFm+eqBLx9gb2CCZmFu1cv
   yemt3BLkks/8oomSPgA8KfeeOfqn9FYJZls9XMirqcQ+ltMUqAtCv61Hu
   bRIlObNuHApVyyjZFkiqRm8jCI9KNGsNZefvD/+YflvW/f896HC95kcjf
   v5m/q6o2VujgoZ4g8E0EcHspQ5MEXYiEu8m8TTqydJ6EkoUX8/Tfx/WGO
   jj3Iaj94IkBQ1Bc9p6UZRGkKxk/WOJWz5ytqUsFaK2KE3usHzSwQllcv5
   gOmtesajMIeZx+Mj1D6MGYVFpINgTackmaikdm8Bi9T915cjkeO1HEFtV
   w==;
X-CSE-ConnectionGUID: ATWL0XiaS0mh1CTuI1ICAw==
X-CSE-MsgGUID: AhOnGOP2TiCF5BLEXHRz7Q==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37547585"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:55:59 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:31895]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 50198270-eff8-40e2-b574-0c0dbefa3f54; Mon, 21 Dec 2026 11:55:58 +0000 (UTC)
X-Farcaster-Flow-ID: 50198270-eff8-40e2-b574-0c0dbefa3f54
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:55:58 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:55:57 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Bjoern Doebel <doebel@amazon.de>, "David S.
 Miller" <davem@davemloft.net>
Subject: [PATCH 6.6.y 0/6] Backport of the pagecache folio refcount limit series to 6.6.y
Date: Mon, 21 Dec 2026 11:55:38 +0000
Message-ID: <20261221115544.3245732-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Queue-Id: CD3C21C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: ekfppqmnhrgwjtn4mf8uteum4u3n9rae
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797854162-986927
X-HE-Meta: U2FsdGVkX1/oufSIgmmp4TVNOM0fCdox8J3gnowOFfyo//yOm6SBzZzF3Cw22z9DOeejna0CVixnRKRsw9jvuKu/+/+fv7Byy6p23HbcNRIU62VJto//4Kp/d69JynrHU4i9uwZBK9z+2R36tgqk34Z9hSO6APVp/Sgc1ZiF56jfh0sXVGNlItMtVy4eBiRGAE/9qQH1rAdGnUcdBMZ5AygiAneojOmQRgHlOL4in058mJmTfuZ0A6+A5AsNof5+9w/3N4uMb2ttoPf9WuzzJe5aq0aJ49wLdykJXFTQ87GX5lMB8I+FX732uv0yEplj1eCcZkc8z9cgzqZX29m48KfXKf4uTdaunDYqGewWBGR5QmHj5s2oGhxl6j4a0aY1SbqVarBMDy4qBKZBYY5dBdkfET2ovAND2HNDHyBY2+ZbOs6QXw09jPxdHeWUkROX9/x0X56OJEXpRDqheUBrzWihm1SSO3UIoDznyu9hSx28VY3LmyyV6HJ7Yc2/j83p3mAQil/tWvJSrFwZZCqRNeXgKocoxcnXcw9IY4XXH++d4ZKjfxjdjL/I2v5S9cq4X4ulD5WR6r5VuBy5J24IqhjCxCqtj81RLCnsdEhuVJhRHRcMpQXqMZu7hxhkNuBd0tLGWBTemLiR9XLnJrXxbKSeLtW/Im599+J4heupkf57Qu9u1V/xA5AqA5Hp/llsSHMH7o3xYe/8ekKcUyIJnab02MdP7W331aJTfehSyttznUm3eHcPooDwNz2WjxZ4lPqcxKgNTG2LO9AG6g9aUZrTvsP+mkbJA+qsoahQa4h/HXXkde8y8GVdird3oQNEf7jfbFNga0i283qnJYibs7/dujuwJlCWcxcTiol3YmnolIw8TrYSd4BLIY/2JvEAT6k4BeY1XfKtLQGo3D10rB04Gy9oV/7O5kif6awH70e04pRNVLl4WeVrZQyzKwCFCxd7rYO4eVcXA0/J3uH
 0exUTWoX
 asI0ZkiNLnUqKr1TbdQyM70QV2X8AcgjilG1keVTKh8ASccwHexgHtkzzRggxqaVuee/h0bhj3uxHSjRhx8Z891v0hNxblffBRlU/NU7KXxSEC7PFDcPadMFKhTu4pusvLPyO/wUmMolMIKgYiO49r25eiNC+kSBDNMP6fPNNdHU/iT1BPRF/I/t/O2oevT9X3GZ+eTR9LjoP8uPYCeHa4TJzF3V9QM0hcWCpNZynkA5AQbEguZRj6tT+vByvtM3p28otDznnZsAnvOlpTc1mg5sDbeNvJ2JFyXaO2sRG31wtndObFDM8Ic98HUnLcNIba7uVfX7MWV/tl0tqvMviPL/SqGA1SxZOpwLZJOem95r3m7KiHgW8y03a7tCWeserhxwHD9h6v9EHs+syV4e8PDcFlFTib2ZZTYQKBVZNLnSruMgrtYVpoIhR/hsokD713UePW0IccSZuHLozPji9xGa+B+Tj9zWc4Et2wTSzgT/dXdO3zPkNH9mZYaqNEunxKsoNkhiVhzd1lZEDFjO4xZUSmXi5BHHoe9zdx/8AsMrUR6Vv1mFmjl6ZSZjyvdj9XcT2QA14l/QEldoyLf+Ay73n6whq/vuk++MZfX0rvWsDtqIvSUk86+KZrNJ+TibB+OYBSiCkQlfJV6qxixMJYu3932Tl6u/KgqDw35TRDL1NnXLHRW35T+1n0UvHb2NSyIPRv6ux1MFJ7Vs86Y4um/UxBUqIwnJRUdMK9ecrUnm+2vN+UWEqa9Fy9eDaoOI1+fhF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this backports the remaining pieces of the pagecache folio/page refcount
limit series (David Hildenbrand) to linux-6.6.y, completing the series
for this tree. 6.6.y already carries "mm/mmu_gather: flush pending
references early before the folio limit" and "net: skbuff: limit folio
refcount when splicing pages into skbs" in-tree, and 6.6.166 released
"net: splice: Drop unused @pipe" and "net: skbuff: limit folio refcount
when splicing from sockets".

The series prevents folio refcount (and mapcount) overflows with large
pagecache folios. The missing pieces for 6.6.y are the mapping/GUP/splice
mm legs and the skb copy/rearrange legs:

  mm: limit pagecache folio refcount when mapping pages
  filemap: Add folio_next_pos()                    [ prerequisite ]
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags

The net patches follow the rollback convention of Sasha Levin's queued
6.12.y backport of the copying patch (ee5c8fcd0263): plain
try_get_page() acquisition with plain-release rollbacks
(__skb_frag_unref(..., false)) - the extra references do not own
page-pool recycling, so they must not be released through the
pp_recycle path.

Testing: every commit compiles warning-free on its own with
CONFIG_WERROR; the series was boot-tested natively on EC2: driving a
folio's refcount towards the limit gets capped at FOLIO_REF_COUNT_LIMIT
(SIGBUS plus the ratelimited "reached refcount limit" warning). The skb
copy/rearrange paths were exercised under load
(AF_PACKET trimmed clones); no reference-count regression was observed
there, though those runs stayed on the healthy-refcount path and did
not hit the new rollback paths at the limit.

David: patch 1 ("mm: limit pagecache folio refcount when mapping pages")
is not a pure cherry-pick - the checks move into 6.6's pre-batching
copy_present_pte() and pre-is_cow finish_fault() forms, as described in
its backport note. I'd specifically appreciate your review of that one.
Patches 5 and 6 also change the rollback release semantics (plain page
references instead of the pp_recycle-forwarding skb_frag_unref()),
matching the 6.12.y backport convention; the rest are mechanical.

David Hildenbrand (Arm) (5):
  mm: limit pagecache folio refcount when mapping pages
  mm: limit pagecache folio refcount when splicing into pipes
  mm/gup: limit pagecache folio refcount when grabbing references
  net: skbuff: limit folio refcount when copying skb frag references
  net: skbuff: limit folio refcount when rearranging skb frags

Matthew Wilcox (Oracle) (1):
  filemap: Add folio_next_pos()

---
 fs/fuse/dev.c           |    4 +-
 fs/ocfs2/alloc.c        |    2 +-
 include/linux/mm.h      |   88 ++++++++++++++++-
 include/linux/pagemap.h |   11 ++
 include/linux/skbuff.h  |   43 ++++++++++
 mm/filemap.c            |   29 +++---
 mm/gup.c                |   28 +++--
 mm/huge_memory.c        |   11 ++
 mm/internal.h           |    4 +-
 mm/memory.c             |   31 ++++-
 mm/migrate.c            |   12 ++
 mm/shmem.c              |    7 +-
 mm/swap.c               |   26 ++++
 mm/userfaultfd.c        |    4 +
 net/core/skbuff.c       |   70 +++++++++---
 net/ipv4/tcp_output.c   |    8 +-
 16 files changed, 311 insertions(+), 67 deletions(-)

--
2.48.1



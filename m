Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32830606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=PIdEjWu1
Received: by kanga.kvack.org (Postfix)
	id 3475F6B05B1; Mon, 14 Dec 2026 02:57:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31F856B05B3; Mon, 14 Dec 2026 02:57:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EEB86B05B4; Mon, 14 Dec 2026 02:57:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 87F6B6B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:57:07 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 755FA1602A4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:57:02 +0000 (UTC)
X-FDA: 85541832684.29.D486AA7
Received: from invmail4.hynix.com (exvmail4.hynix.com [166.125.252.92])
	by imf08.hostedemail.com (Postfix) with ESMTP id E70BA160008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:56:59 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=sk.com header.s=skhy1 header.b=PIdEjWu1;
	dmarc=pass (policy=none) header.from=sk.com;
	spf=pass (imf08.hostedemail.com: domain of byungchul@sk.com designates 166.125.252.92 as permitted sender) smtp.mailfrom=byungchul@sk.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235020;
	b=zviiw7L+HcfnQTAg5WwfSE8ezx0ZdLfnFT8I15GKYgJnJXuR09x//aSKONNv53PIIbin80
	1fxLs2FGets8956ywb3a0rjmCGRxBPK8wPv1VmZKKcfV96uCLO02LoVMS+8xh1TMnHZhol
	U0OHlydnKoRpEIsNKDhQXmX8mFiK/iw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235020;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2vzzV3/gzTmH2ZQedcMGMOproDbl4XEF8FuXqMasJeI=;
	b=18ynBy4mNr+AxtexZrhtKFoux3q/e75qL6NvZEu+KLJwyeit8Ay7gBv5vZDEjWM+d8+7zL
	EoJlX27HhVTHuolOeS1W4I0MSx4D4nusZGekWABLyr/LdIIO0lB+Rt3GnZHUfIBA2viorT
	22M6BI8m8k2lSpf0R4fnPom4J/IX46M=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=sk.com header.s=skhy1 header.b=PIdEjWu1;
	dmarc=pass (policy=none) header.from=sk.com;
	spf=pass (imf08.hostedemail.com: domain of byungchul@sk.com designates 166.125.252.92 as permitted sender) smtp.mailfrom=byungchul@sk.com
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1797235015; x=1799827015;
	h=From:Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2vzzV3/gzTmH2ZQedcMGMOproDbl4XEF8FuXqMasJeI=;
	b=PIdEjWu12GFSQ7QSK0fz5qMvHETFsdwwiPFu1z45l+SBjqX/5WqzF5ltFCPaExlc
	Ft6JynchOCU14Cs/GuA3wv0rDUuETqUgoQBUwP+j1xtS8B5P3TrMEazQckPSUx5l
	INn7Xl2cSvpA+o5IziatWneDZOEbuodKvY5Wk2jcVZm7ntQaa1KsOvLGoHtnbQ4K
	HnXSn/ETVHsZ2tj0H6FftgGFY155I57YkI771Ss4Fyz8owKQjxBbm5YP7rZHz4kr
	S39X1PrGF1TlN2Oii5zlrlUuxp9Pgcjta+j2ey030w7bydPLrR6tGzxoBvRJws5y
	uIiuPNuBBTUEA4LdMKH70w==;
X-AuditID: a67dfc5b-403ff70000009fae-da-6b1fa1474a8f
Date: Mon, 14 Dec 2026 16:56:55 +0900
From: Byungchul Park <byungchul@sk.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel_team@skhynix.com
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <20261214075655.GA23969@system.software.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261214075502.GA21347@system.software.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214075502.GA21347@system.software.com>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-Brightmail-Tracker: H4sIAAAAAAAAA02SXUybZRTH87xfz0uzLq+V4bPhtqRjMSEbm8siB+PXxdQ3Gj+i7sZdYDPe
	2IZSllKgmJngmLAWLOJgQFdZO5FWVkVKAbsxGAUGLCRUtoyK0IErYVVqM2KYgIK0uri7X/I/
	53f+F4enFWXcDl6jM0h6nUqr5GSMLLrFsf9Vx+7cg4GxZ8DW5ubgcvA96L21xkLY/xkNG1ev
	I7CcmeOgfWyJhVOzv1DgtH1JwULnKoKrrlMc1FaEKFiZGcZQ8WOQhkueN+BCsxfB5NQ3CCZG
	90NjwwiC9vmLGIY7mzDYOkoxzF/0YpiZm8Tw3Q0/B6YHXzNw87KNg5B7g4XFu6/AsiUVfltu
	oaHFN8dAa9M0Dd/fDbLQPV2P4cbKSfD2LWO457RhmDLNUFA/3svCbU8nC+XN7RTUuLfBYFs3
	BVVX6hAsWDcrxyw9FJydsHOw6hxCsG6qxnAmcoeB2O37GOxTAyxccqthoayGg6qysxz0rbgQ
	nB8K4ZeeFV0BMyu6m9xIHFiM0WLfgF70WWewaPcUipXlN7F4ejDKin/4qpHY4UoXv+qJUKKn
	1cSJnqUvsGiO3qLEkYY1RvTNZb29/X3ZczmSVlMk6Q+88IFMfbonik/8LDNufNpIl6Ja3oyS
	eCIcJpUNf+KH3FHlYOPMCHvJeGiQizMnPEWCwRU6zsnCPvKT+RxlRjKeFoYE4oz2MvHgceF1
	0jvZnRiSC0Ac87NMfEghjCHSf+Hb/4LHyGhjOLFAC+kkuB7ZNPGbnEqc64lCSUIW8XZFEiW2
	CXvIta7hxDEidCSR/tFzzL9Nt5N+V5D5HAnWR7TWR7TW/7V2RLcihUZXlKfSaA9nqEt0GmPG
	8fw8D9p8zZaP/zr2A1oKvOtHAo+UW+Qj1btyFayqqKAkz48ITyuT5V0pu3MV8hxVyUeSPj9b
	X6iVCvwolWeUT8gPLRfnKIQPVQYpV5JOSPqHKcUn7ShFNDEbw21ZmY7YnvFkg5CWnvJieLVQ
	djK7rm4x9taajn6+Rq3d6bZcMx4w6l72GY5kRdLszf1K8+rfk1fEuvKKrW3qlJats2m1YzXl
	xfcsGUNh7/SD+0cMmTu77gQPDQR+n2h+svK1keLQUWPtJ+d/Xcx+851dGYFjmfUOWb7TlK9k
	CtSqp9NpfYHqHyIk8VWWAwAA
X-Brightmail-Tracker: H4sIAAAAAAAAA02SfUzMcRzH9/09d9z2c0pfZdh5mkbYPHwaM3/x3Yx5nKcNN37TuSvcqclk
	rYSulIR0Tip0qVO6nhy5uMopErI66UqS3NSah2VhpWuM/17b+/367P3HR6AV3WyAoA4/LOnC
	VVolJ2Nka5fGzV2VPUUzv6Ueg6nIwsFd1yawv/rJwnvHGRqG7z9CkHy6k4Pip19YiH37jgKz
	6QoFPWU/ENzPi+Xg/Kl2CgbdTh5OvXDRUGBdA1evlyJoab2J4GXdXMi49BhBcXcOD86yTB5M
	JTE8dOeU8lB9pY4Fd2cLD4X1Dg4Svt9goOmuiYN2yzALvV0rYSA5ED4N5NKQa+tkID+zjYbb
	XS4WKtrSeagfPAalVQM8fDSbeGhNcFOQ3mhnodlaxsLJ68UUpFr8oKaogoKkexcQ9BhHdvcn
	V1KQ9jKLgx/mWgRDCSk8nPZ0MNDf/JmHrNZqFgosodATl8pBUlwaB1WDeQgu17bzK5aSvOcG
	llgyLYhU9/bTpKpaR2xGN0+yrBEk8WQTT07U9LHkmy0FkZK8IHKt0kMRa34CR6xfzvHE0PeK
	Io8v/WSIrTNkXcB22bK9klYdKenmLd8tCz1R2ccffCM7MhyfQceg84IB+QhYXIhLkrJZLzPi
	DNzYXsN5mRNnYZdrkPayrzgHvzZcpAxIJtBirYjNfXbGG4wXV2N7S8VoSS4Czu5+y3hLCvEp
	wg+v3voTjMN1Ge9HBVoMwq4hz8glYYQDsXlodISPGIJLyz2jI/zEafhBuZM6i+TG/2zjf7bx
	n52F6Hzkqw6PDFOptYuC9ZrQqHD1keA9B8KsaOT5cqN/pd5B35pWOZAoIOVY+Yq1fhoFq4rU
	R4U5EBZopa+8fMIUjUK+VxV1VNId2KWL0Ep6BwoUGKW/3BQxtF8h7lMdljSSdFDS/U0pwScg
	Bm1uYC37352R5R6ltbYPF48/S8851FGcHXf5VpcgjnftiG9QzEHxk/THgsWV+bDxTgm2ziZp
	lsaZ2+Kn9059krg+VmrzZ6c1FPQsmfw8OmXMjqqutIzERfU+zanJnnWenc9Cog1Ot/3ekg7O
	b/Yb/4nza7ZuKby9IWD1wqDlzq/jFisZfahqQRCt06t+A2MbviN4AwAA
X-CFilter-Loop: Reflected
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: recga13q57z75nf46aq6wyuebn5175uy
X-Rspamd-Queue-Id: E70BA160008
X-HE-Tag: 1797235019-272058
X-HE-Meta: U2FsdGVkX1/2yyvrFNV6zKShLvRpVZU3RynY8z2Kg7+bcXXpX1op29UyOL5VJZuQvYbj+RLrL7dKC1haJn5bYbF48lQFk/AsQEewrD+3WeU5Ex84kupDLwRaqf9hfI/wIZL3P1YJckLAcWHoAPLFBeQhuLJhx1sikhGOxvJSyqBEkg7tUq4LONP/WNd0lFTit9q7s7OHhKTWxeqdEJ28vUqYhBV5ydslFOw+TEBoAxM1QhmQ2tjKc4urjZXHPyq10DdjdnHYxuF/BolEW0jTKqvluVSS8xQU3+L6PQTxRbxDN9Qxf2eC0UVTyDdOHE1dlBEC44DDFvE8QDTWm7zZY1FNNzbwjb9DO74odwmYcVsAr5/tDQLIxi2tYoKgHmmxtXeRm2BezLHUiKGpb8NGeO8z+uZ7pdSjEVWeTgEp3ejFmbWvzB/0ofzBa0YLu5OXeivtrNlWySj6IjB/72oOOmNCOmSNkWRnWwSo8/hL7f+17KQtikUJ6cNSTn98+zTEkTELEx2uhg+93D1bK60gMgy7n+hzgbYskQIJS2XFgqY/LGeIjmE+TQaXd7uPzZjI4inVOUluGxIvo8KhV7Ah/+o4jvUTTPp0Tw+Y8mYpOhrxXrn6hxRAwt2hBGkoS5WOgP8KAiMChtBfLoOLP3S2j9Uf1HosRGTTsgehyn72g8ObAT3gSK0dnCQEI+9Qr94trhO8NowZyc7TlAN42mOXhZ29Mf2wJ2y494oIixrxuzoTBpXJXnsj0xE6OmBFv+HlCyZVIlB8lUkNTcmFtkjc5jmEXJFQ3v+KK1Csw5U8zs/ThG5xosIZPlBDFN2SrsEulGHXkEhThy25G4mLlJK1WI2j5p1TtCTFrgY2G2/j6mQ2Xws26hTb9hjYeRYj52dvyl5lDFyW00ZtOzK6zTmUYS1cKfa4v6e6N8YS6sm2FTDJ7ZJUre5OsLtlJaoGdgwdeRbX9ZQyAKX9M2Vy2sM
 4nc87CeV
 7ED0pYz0BcjvpCW5WBIhobAZXGQnTJSu4q0lSSkhqGNe8obJOgHyZ1pXCvWZsGNu5wBUFaR8nJz632jmpjZv8OP/CH1vIZQJS+y5fzBC46w1xOgClKnSnPtXRtcWBZZEo9nZFZAnVBo0ylmgHy1y7slr50hI9f35FQM7g/DEhG5aLxBLRsmRhbALa2TclyiWNg9uaTh0IaQ1ney0YDkQpIn+fiW+uFrWzePhnwqzVyWyofyFetaWLizPyX676e/N3W5p98JVUzm4c+nFpeFBHbOFGHcj8V1c0UnuThQoBDJ71Kd6Xo5VX8yPMrkR57nqLeYyOpOfwKYxcmzs7zjBwHpr36XvjI0jE4/BfjoNVgE66MdDnlgxnTVc6P9+lXWXttAowQkvKtQpu8moPvcBj3c+S5v3ZLrZszbI1xTxO7gx/lkaY+CyXPiz/9ViT4t8QR5cBijh2hUFScXHXJTNxaImAa3qqtg+CmShMmon7Zi516rNYcdWUDl45fIYl5tiODVFoVvI+L1VSCV96KTZvJEu9XioRRhHyhP7oa2s6I3T+1UyzhbLySHFErPZQlngC9ynu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 04:55:02PM +0900, Byungchul Park wrote:
> On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 282 series touched the migration entry, drawing
> > 1,328 replies (182 series, 772 replies over the past 6 months).
> > 
> > Byungchul Park - no replies.
> > Joshua Hahn - 5 replies.
> > Matthew Brost - 23 replies, 3 over the past 6 months.
> > 
> > Remove all three as reviewers.
> 
> Ack.  No time for that work.  Thanks.

I should've told you all in advance.  Sorry for that.

	Byungchul
> 
> 	Byungchul
> 
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  MAINTAINERS | 3 ---
> >  1 file changed, 3 deletions(-)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index e5163bfcc858..64d95ecca4a0 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17644,9 +17644,6 @@ F:      mm/workingset.c
> >  MEMORY MANAGEMENT - MIGRATION
> >  M:     David Hildenbrand <david@kernel.org>
> >  R:     Zi Yan <ziy@nvidia.com>
> > -R:     Matthew Brost <matthew.brost@intel.com>
> > -R:     Joshua Hahn <joshua.hahnjy@gmail.com>
> > -R:     Byungchul Park <byungchul@sk.com>
> >  R:     Gregory Price <gourry@gourry.net>
> >  R:     Ying Huang <ying.huang@linux.alibaba.com>
> >  R:     Alistair Popple <apopple@nvidia.com>
> > 
> > --
> > 2.56.1


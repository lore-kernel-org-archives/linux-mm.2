Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15A04606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ViikmKv5
Received: by kanga.kvack.org (Postfix)
	id 1FB9A6B00EF; Mon, 14 Dec 2026 05:28:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 185996B05B1; Mon, 14 Dec 2026 05:28:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 076136B05B2; Mon, 14 Dec 2026 05:28:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DAC346B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:28:56 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5B562C02FC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:28:56 +0000 (UTC)
X-FDA: 85542215472.23.32F5FE3
Received: from mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	by imf25.hostedemail.com (Postfix) with ESMTP id 13CFFA000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:28:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ViikmKv5;
	spf=pass (imf25.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.43 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244134;
	b=KPMjc4fIW53h1HHtuQqfflCrn9pwWPAjc31ke/Z17LJkgplRCs+hs9vxUA/vOVIE/dRl+y
	xHDh+c4+hq2DprCkV8Y4KVgVduhyAM0wnTR0NlaJDMUMvvzGqsolsxDTPmw1dmI4hlJM6S
	gudtNVa3wpzxiq2GHbJ/OCKvT81DDn4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zvNJXUvxb4w9aPMHZFFsZtZ3Fd1J7Q+EkA+PUMojLAA=;
	b=M/L3wzFp5ZKoUYNZgHeAwigr9JJyL4JyJ7XNpfgb2LhoR/ldUUDtLk3cvqE2S6WbbwycYq
	mD3FzQGPCjPA9jhCGrQl64yiWLZdwwxqorRkZtp9irT0gzbQCyDkwWj2hmDoc9vwokXbcM
	UQkQJlTY9oz6LmpN1edCwQsz6IdCXT4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ViikmKv5;
	spf=pass (imf25.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.43 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=szXqv5Khw1OcdTeDGyKuQbJEP8RAwXruf5SooGRnxMg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244132; v=1; x=1797848932;
 b=ViikmKv5XSMFYUbrCwLZ/XwyPJMG3rXKvVKTzxeEYvtrv4piWyGRkisqkYOPX9SC7YVS6F2R
 mtIJQZw3OyetIDrdtEcLg6uzv4uRsulQK6fWdYCQlpRCahUU72w/Ux/NSHBOJAsyG8nRuiUd1pi
 7ggAxyp1oM+LgdaN4SPyAmd8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 69f45cb3aca6c4b8;
	Mon, 14 Dec 2026 10:28:51 +0000
X-Mizu-Trace-ID: 69f45cb3aca6c4b8
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 18:28:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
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
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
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
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/13] MAINTAINERS: remove inactive swap reviewer
Message-ID: <ax_E3gE-AKI1KhOc@fedora>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-6-01225afefe67@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-6-01225afefe67@kernel.org>
X-Stat-Signature: j6xfdtuqqr3yuwyc98acxm8gqzwdfx87
X-Rspam-User:
X-Rspamd-Queue-Id: 13CFFA000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797244133-846079
X-HE-Meta: U2FsdGVkX19FwhgOl++Un/E+PtJWpmXeb88tdYuZhZuytROWbtJNBoY0KVGyZY9FeapUZSkrIRKzx4bBccz4YAD+A3/5P8uYgLgu9c0wlIarzaQneqYQFBzQwk3oFwNOIfkKOoju01kZnGX8BoVTR8RHEnzvr0883VCSXIRBQMJxmQR5C5q9aiJ3xPdtiVClE0r0+O7UhG0Jq/yyFlECxFTskj3vgLxcQtgF4to0JgXAVe88gk7Znm0H6OSbHCRAUbdCRKPOWADk+97qjhUYyc5Wic9pjNcLnMYJyffQs2/0el2okKPqwLhC53zZeMYqAAfEim0hnUwhk5lyHpRkLAVQOvP/Ly8cN0JvPQ04mx3tG7ncLP/8PcxhD6t2PXPgc1zNSH+2yFWTbPLC+sF21X4RJfVrfr5q22ZN/dhqUhZ8r0eBvu2ZW9VmFUzZ1aXb/Ui5YSCNB/Pzz9aON7Fonk97UR58B6/ZC48orog2Fwm2LUKOsVJHNn/+EYq/Lil2Bm2d6DlLnTwmRFAyLJ/MZO8zo+QmYznSC1pFLyDwB6o12bY1+NbF/cZGzwogZr+pG9XAsH/d3cn+vd2lOltlqvHG80nrcl76pi400UJKYD6k/7m+QJi4Ms/CCpyDTVm8m3/EIr6tVB5fh8wVTO0BOVITDxydanyhiS8AIZewq34JVpSD/09U7mwEJKg0whWykNzFFw2b+4ykuyWOyiA11/9/0rQAxcUL1EGM3pqHAupXPDql+/hoK7vE618+/Bjy4yigXb0SAEyu/cOMHfTj8G/I6Ris07+rikLKP3OH0pQ+aqCZaaMQjuWXsMk9a8ItGmGe0geKihRjXIB/v80fkLn2+9fW4ILI/BN+2u6kGiOQV7CZ/KAbp/pxft88K/QaL4RpmuYFaL+X67QLto3uvE6l7hjAV4SurrMWhIrXp+m7ptAS45WUos66bAPYGd9qXw+T94lNvziy4PO4CD0
 u4e3U63/
 0ruiHA746JiSQVDXzEpR1nPnTEQo5vJ16WYz1YiP/5TvE4/tSWEiAtcfwyeXE5vG7I5ZLS2pJNhw6TrDCsnOsuB8+tyuRbKK+c/TJVJCHkykLmv2LB8CjnnNzvHnN+Hykv/T5J+cdcpcR+N5xw5wyB/qlpuiO7OY0puqZu31uU02F5hj2Ki3QJz2UvQCtFwoFMafmmZY2slJwG1BXAn/tpf5SSkcrjI0XT7hC6765kPFRLXTmj4iPkbVjaYaUN/u/moDAcJQlLg/oc87vhMOTnoizTwIXFUtAyrk+WQvDcH569dHSygB2nBaCzjBR5iroHXkBDY7TcklszqQGkQWe7R2eFHmjQtyz70IjntETijtig2tlMXBtcXLGORtcdjJY9W4i6tycGzbY9KDoVPm4Bvsf6tJYw2WBg8wu8tdZv7w3kGAJi3LlVotjN+6di5jPlY3UcnCMXwq6Hj5NRLQaxUOvxgmwZ110hDaa/hb+J/sPKbrCrThsQ9yVGpEUZajOkQzjuJVHQlnxd31UTNST4+aSmVpo90LwuwOZBT29u/ePw1PpLfyatCdFe37IUrdaIsp9wCOPTIxrbDrgT1J+VTwhKHzkxBZrlsz3cDVlLiD1XCArprYE/FBJ/GpCxo8nUiJEBnjGzfSY4nqNzmX4qxpWb53HtsFPpCxxWJhDD1NEkui1QRwwPIajPlpQLb4DQJhXlGumjZ58CkA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 354 series touched the swap entry, drawing 1,568
> replies.
> 
> Kemeng Shi - no replies.
> 
> Remove them as a reviewer.
> 
> Acked-by: Barry Song <baohua@kernel.org>
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 1 -
>  1 file changed, 1 deletion(-)

Acked-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 022648fadf97..e7569cdce0e7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17877,7 +17877,6 @@ MEMORY MANAGEMENT - SWAP
>  M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Chris Li <chrisl@kernel.org>
>  M:	Kairui Song <kasong@tencent.com>
> -R:	Kemeng Shi <shikemeng@huaweicloud.com>
>  R:	Nhat Pham <nphamcs@gmail.com>
>  R:	Baoquan He <baoquan.he@linux.dev>
>  R:	Barry Song <baohua@kernel.org>
> 
> -- 
> 2.56.1
> 


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BD81606A686
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew4046Ca
Received: by kanga.kvack.org (Postfix)
	id 9B39D6B05B0; Tue,  8 Dec 2026 06:38:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9638A6B05B2; Tue,  8 Dec 2026 06:38:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 852466B05B5; Tue,  8 Dec 2026 06:38:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6702B6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:38:18 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E5C3E120C0D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:38:17 +0000 (UTC)
X-FDA: 85520617434.17.899A6C7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 554B3C0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:38:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ew4046Ca;
	spf=pass (imf28.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796729896;
	b=FS4h2CdHlcs2zcaxcOGp9vUeUO/fMGHj5f/t0LkMgVc7E5yXAKyTu807AGdEiIUxQk4hFw
	RMolUmteZCpC8yJ6mk9SS6+/lbAuzJyk5K7YWu4JwBMa1AZFCBINWNAloAY64O/VgJHjsO
	Xuf28Ec60B4IceIpq9Jb579fheWp4yQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796729896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cqs3vRT224e9HKuJDtWC9m8WrYOCn3S4F0SmPQNsfMw=;
	b=X9UAHvH0nq0pRfS7cVQp/qs56QOfYnjZhLz6AeLn2r+s4gGplkHNe5x2axEQ1pV+S2lQDz
	6OGdEqPQTWMAlr6kLiTqxtt5olrw9DB1mmCzZjQLpOQ5p5u8q19WnubvVd1Cw5PESS22CR
	YmWWs3pvNXYfg6gqe6TkaN11m83BwOA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ew4046Ca;
	spf=pass (imf28.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA582612C2;
	Tue,  8 Dec 2026 11:38:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06DCE1F00936;
	Tue,  8 Dec 2026 11:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729895;
	bh=Cqs3vRT224e9HKuJDtWC9m8WrYOCn3S4F0SmPQNsfMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ew4046CapW7txv+38sepLNEND9CyyeyJWU8pLBLK51jgVgO1OvMt+FPKrM3b2Vpgy
	 ERE0E5302GJOgfx9WBgtvp3aiQ1IeqpwE0vkTp53gbRbJ/3dR97bK73+m+L3aP2Pqh
	 +diYSci4RmjPZhHw2cQq7oXwWSgqoljTW1+sr4Cfc3atJe1gt5fIIaaiIasTGmP1v6
	 ByFZCoguSIPsBzIDqglZXEzx13U0ofceZyNJ6fcQ8xw6B19ildp3ab0pnXzomfJ6T4
	 YTyMAryBHrpd+baYzTMokpnf06A/0r+dPfzj1JvT/LnNzOHEOdO67UHVPbCdYXd1BV
	 1Fy1a3FThbC9w==
Date: Tue, 8 Dec 2026 11:38:13 +0000
From: Harry Yoo <harry@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
Message-ID: <axfr7EXo_xw1EFmJ@thinkstation>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 554B3C0009
X-Rspam-User:
X-Stat-Signature: ehcojq986sziagne8izunr4cgz8em4ej
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796729896-257784
X-HE-Meta: U2FsdGVkX19lpR+vRhZlH3Hk3yqY3QvIDCcgORsaTAaQ99tNH0cl8VxI7HD28n1o+CHpLbwJ0fULX0HR2JtEmDy35iXeLXtKKCQ1W+h76AW/5g2BW4yz06gStqPyGA0e9oIPD7+g3RIPkrXIeNw6LoXMfBmxi5AJvYkwOvOY3PefcADVrsEpHqBO9Qv8DA1VE6njNbGHr9KJLATZdu3SCDz0fFmDdv2EOpRd5geve+YLo6cufzkybo5cOrrRQBZuDaPvvaJ2yTFOoNrxdSUnV+rnHcSZ+s8e2l7EPLLtSSsKn4lJGozd+OtL6Gij+8eekB5wLpzSn6LlyxD+9DIyDy7sjGu0Ho6bki3DJGEkdj5A7Ib/sFmIbIIrbMSnqfG6UcLt6Kel81gNWBAAhy7e9LmR7OGCHH/9yVm6WQO17FYFzjTioXIZfaQ06IkpjiZgLreBRb7REStb2Q3IPfE1SK0nJuS2nZkjmofkCd4KYRLKyDr1s1sGoym4GX3gEVPuIn7zs+H+h7qddOIdSoJkri3IewJJmPcU9vHd3e+K97VE+pzgdwS8b/Pg1N7W2qRkqdxl00Gr2fNZwOUCLI5hYYO+cGzKQbQ0xZp6e+ibMzux2R8JnXej4Go/iic1mLTcK+AYTuwbm5GjwMuNpLb05GCTAhVBngi1jYQ32+X6WJqeL634xm90w8j9/JDxUDZ2Mf7PzRAp/XiF8+hnsMP2k7KWrqLQfRBv1N6iQeENJ9Hyr7rIb/fExM43UlVTe13PkhulrEaKjFuQpFHxN2hnY3YAKE+1NhoAFadjukOsD6cPF9NjeEGKaO9f5p6oqPegOZQlzZdrx+DsB68xDhXX0/GjtWlx3omKT49koES2uDsMbKZixFe0EVSHBXr742LEGrEElvQPGGTNgm71G85TgjoHevjZlMggPd6I0C5C8x8Ak/iCdlBKdlEgq5Axhv8uDutJN5SI8hopiPGUDMA
 d9Y3Ntsg
 5aCkCzWr4kh9L0lP0F0RGaKCqY3Bz28Kx8TddOOWBhS9tY+Dy36LXldQl6YsyRhzedy22xvDar4pz7QYllTulCIvnaBc2AMXq0FzTCqwJ5CPxNNhfzqY4oVWf3uz2CweSkYnACCB3u3i6gJIfdcURz7u0n4Z3zae1fxgNp+Ii8Y5KEMKrYgX0Vg0qcauNL6UB0rJnus2tdeCXnbJFVbLJrkdjvkiKxh//DilNQHpH42D79EjrVBuTcH/9n6JiicJyGDQu/9UwjN7haaEq4kHwIikoF5YOpuGiHOz6QykkYfRbTr5r/Zju6Ep2jO9HWlrjk5diOGuBwKeBXhcJqKrOy/TUxl0bnkHync4gBHEq0FqwgHbtHeDxpg4ky9aH3wll5joF9FQsgwuWdbnJ6VNtUhCN/3fqR1EtQidTOMvCEvJnieDAnoY1hpXXC78lsO0dhgww3mNdfLE3SEhwDPVD5h0mEb5RGLgmt3S9zSaYPka6py+S9GfzHE25Jm+cZaHh7IP70TqI51Iy+Vg6H/T/CZl6ZSqfx8QWh3lSGCnETm3CzjS5+6FrIpavZncbpS2wnAl1exdePdsPsSU/zyUkGbLIa52ZwUAW3rtoMSPoj2m5mlNTJTqtLdJbCgiA68v5ybrTqK10CsOG44ahxQPZ6+fU1nhvZWgozmCowkZUYgJAj7qP9vju3+3X9dmZ8SWBuQd4gy6Gl0+CAJp54YwnTUJ4pw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:59:01PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
> 
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
> 
> Remove all three as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a4843d383a39..739c3c142c63 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
>  M:	Vlastimil Babka <vbabka@kernel.org>
>  M:	Harry Yoo <harry@kernel.org>
>  R:	Hao Li <hao.li@linux.dev>
> -R:	Christoph Lameter <cl@gentwo.org>
> -R:	David Rientjes <rientjes@google.com>
> -R:	Roman Gushchin <roman.gushchin@linux.dev>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next

-- 
Cheers,
Harry / Hyeonggon


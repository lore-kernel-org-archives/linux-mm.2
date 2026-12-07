Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C86F6606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNmv78ZK
Received: by kanga.kvack.org (Postfix)
	id D18836B05B9; Mon,  7 Dec 2026 08:45:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCA776B05BA; Mon,  7 Dec 2026 08:45:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDF3F6B05C1; Mon,  7 Dec 2026 08:45:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 60BE16B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:45:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DF515120983
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:45:08 +0000 (UTC)
X-FDA: 85517308296.08.4AD66BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 58563180015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:45:07 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NNmv78ZK;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796651107;
	b=hQFR4zcrV4qah/AuTCkFDOeJoGpn8Hnxpiwq0Dm6JSJ5VrmlnAoqZzlYD/pMy8dsGQ8ZPi
	zAPIHT5UFTvDqU27BA5ByPb7m2vYmaBb4lhIUJZ0A8NRijGqk69ilAP5b53pF45EWLzm9/
	fbZEgGStUSjZBTf5ESyhFZV0lxBZO+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7Wp2jb+8gruoF0hKN407lDz3KxRzoZDwi+CITSfPCBM=;
	b=FPctde8O3u9GKSC8c996xNmlTyfeLukqKWG3apD3TacmBkO8ZKAL0O8GWXy1nNq+8bBoX4
	y0JaxZzgu5r7yvCalCvbmIZaDwzdMAyQ7Xb6QMxSjDBDSrnqaN58NW0HVIcNAAD101Ll7p
	5oIi6Bv7r0dmWpymOnnF9BZDPGzfbig=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NNmv78ZK;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D80FD62152;
	Mon,  7 Dec 2026 13:45:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F641F00A12;
	Mon,  7 Dec 2026 13:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651106;
	bh=7Wp2jb+8gruoF0hKN407lDz3KxRzoZDwi+CITSfPCBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NNmv78ZKfG+++M+gOLYawiaTkwoO7Jkj4CyYPSHjIJbWYjqqUOCruF6qXhC98DD5b
	 PI3pb4x0+AfB5/GTTrm5oaVbFG63OjBXF5Rvel6a0q0Lo4zsg2fiwOsopiaZIX4eB+
	 1OLEntO4W9PeyFum305ItorHawzps498/bWxXl+49b79uQL0JBtxpfYSIwuahLrs3g
	 cDI0Lbav2qeLaCiLeoR6xldvYx0V2Y+13kWtjsRyM30a43bdJbN6COMmZ4W9jrLMHI
	 3rKkURR8q6+sBOqeF5+Q9s4GG4R8cgzhHWMQtAcQdVPMlNCtKoahxZYPXPICdBFt9/
	 ws9cXiYTduVNQ==
Date: Mon, 7 Dec 2026 13:44:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-ID: <axa36Dv1duMN1rOH@gremlin>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 58563180015
X-Rspam-User:
X-Stat-Signature: ebzdm6tje4aur3ajykxemqk3wc8zpxfb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796651107-507798
X-HE-Meta: U2FsdGVkX19RR0vXOMDjNSwwCpA6iDqTaG5wFjJB9XZgNM3VsAFR1T2uNaXBo0yhicfsiJZqcUlR9GAAog08cZaogywonhVmbrwH5edzhoBzf3qHibWZknuhE8/TotnwSIQWjDh1wuFJKWD92LT7dfKav9jBla1IKcsCXhMMbcvXmQhIu4S+hvA8TScCXZW1/E7sbd5rC4Xwz5/NsZbBeU3I08tkzqfKvtfO9ymjqDkgKs8cn+7Ne8O3P24OMudFO4BLWC+Ovk6Asd1kIvmuTVLv7p3E+7onzxBf1QKCs/MiVcxcQgEk52ZhCZCARCMEffzEHqctrLrWsKfJYAKRVvlH8S/a4jTt3slTrrJAx576oAmBdcO/je10/xyrf0a1rpvCnRDGO43B1ukKgBXir5e6njahkncP4neCn/P979QIDwOMKIexLGjNCEtE4PkQfRup4+y0DOSHph3S3fVSGEN1xyzsNG6Wx8F/SlndhfmpUqWm5vuEHOkPGn1dUwVc3F4++Q5w8WOR85q4BooICQ1aczBro/bHUStSwOG8eAKfRi/6IJHjIDvqh9bg7LvRRwRNmM3v8WQotC4670VZULieorK+HhZXw+TIMND6GnUqbvEPNsOcqWpr4kKWgYKsFMQL65HK766vc1tQOI91ijgj169nUN2vZZ5ZMLsofx2Z11Cx//TLmrKD34macNjJ7C7RTl9BqXtb3iv2SkuOHG78IUOCAlRt8Z7Fy8Df8yqljb2ETYbCxIvtrvCgeIORwX7MjBvdRVDjKsVLv/b+PJC95ZdwslKVwJz0wpZKcA/Az32BQOFRtRCYCQjJXR83leMTt69AY0IAt0SRJWsg8tXa2JKUi+6yWjUrhfzQLFAP54gavJVbXucygdkJvNd8emN0l78cD/sIBEyr+BkqSOhJO2/OIsNBSK/YT0h0cPBkqo+hPeokfvrg5tRfdw/bXU4F/+UYrHN1WLCXgo4
 X1e4Rrhe
 vLXjGALJc9zpmFaTrG09UmOltHPUjsVEZFv4aEDla/NaF+HTlu+qrbH1ca6l3jjBFZqCFZ3D23QfTOmg71CSGCs8t4q5NU9I+7tObUp/niU2mkXM+3PQDW7Z32Q0JPai5ypit6pe35fu3vuMNn/2V33e4wYeu++88EpH8w1chYWyoE6au87gS1XU5b1Ost3NQBDeSIOtIzQHLpZkVL0gMJEkXPVzPOUTipvI4SvswYsID/Zs3nF5/DRXjDx7COEqdwE5ZlDFm6rimmZAbv6gNZlhlcb6CWTJzs4newrTNJQ0KM+V6sF+A3QEFoo9m4bH8b71jkeIK1xbp7+t8dP1xcFPvHwVWCi8w/Qm0AOt52tunPG2bUiQ3gjE8+X+HpxpYweEyDD+dh72MdwBtoNGFXO2bX6y9taLOpjKTErQxLJAgl7tZ+GqLO8KfkuO2lAc2WEB+gfSjgnFXVgar5CmZyeDWZAmeXxR3AlN5ynv/FEWGk8xwoaFs0GumQOYJsMBFHmP/3L8F0a6rkKslg48t+hKrc2h6W3GeOofhe3MLSUfr/akmyDNzyWmMk718slcq+4E4bIpaHtzZMfajjpLW3oGDZwCgeraQ2NTW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 04:21:54AM +0000, Hang Zhengyang wrote:
> When a large shmem folio is swapped out, the page cache holds one
> multi-index swap entry with the swap slot of the first index.
> mincore_page() gets this entry for every index the entry covers and
> looks up that first slot in the swap cache, so every page of the entry
> gets the answer for the first page.
>
> The swap cache can hold some slots of a large entry but not others.
> MADV_WILLNEED on shmem reads in only the first slot of a large entry:
> once a 2M tmpfs huge folio has been swapped out and has left the swap
> cache, MADV_WILLNEED on its range makes mincore() report all 512 pages
> resident, but touching page 255 or page 510 still takes a major fault.
>
> Add the page's offset in the entry to the swap slot, as
> shmem_swapin_folio() does, after checking that the entry is still
> there.
>
> Found, fixed and tested by Claude Code, I handled the review process.

Thanks for acking that. But...

>
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>

...You are flooding the kernel with patches, 11 series across 4
subsystems over 23 hrs:

https://lore.kernel.org/all/?q=f%3Ahang.zhengyang1010%40gmail.com

Don't do this thanks.

I'll take over the patch.

Will give Reported-by/Closes credit.

--
Cheers, Lorenzo


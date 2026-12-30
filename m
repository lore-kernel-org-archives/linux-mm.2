Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6027D606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foO5+j+I
Received: by kanga.kvack.org (Postfix)
	id 123E96B05B0; Wed, 30 Dec 2026 14:38:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BC5E6B05B1; Wed, 30 Dec 2026 14:38:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F141E6B05B2; Wed, 30 Dec 2026 14:38:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7EB696B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:38:07 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D65DAA0195
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:38:06 +0000 (UTC)
X-FDA: 85601660172.27.C2FB9D6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3FC8C18000A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:38:05 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=foO5+j+I;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659485;
	b=L4yL2UxW1X+EiUHQnwW1G+2U4ol5caAkp4TvC/FTEx/lD6zvF4PoN5vWPdwGWhhUvarksa
	eNkQLhoFtprUcm9ywxi+0sFoHcwuO9ohjH5wWn/aZobKYZz+SQE9Z6k2luvam5dhOe1MwJ
	DoBPMcd+jLRnp/22mc3gWVd+k9Izpcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A1DvePFXsjl2WcI52a4twTIW3amnSVnxXPs7ptZsxtc=;
	b=pKGDOlHbkGHzccYeZJPe+jkoVX+E7B11BCRrgjaqadxtZUedfGKPz2lxtwB1kNw+99ocoM
	BhYw47mrvVx09q4XVjU3TnyReLweNqdI1ESyXNbA+3OJvmcpHhxGE7+IPIp3MJ2xoaJVVQ
	5Uk/cGJjwZn5BTrX9MovEpXFFtRPReU=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=foO5+j+I;
	spf=pass (imf24.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A69F36182B;
	Wed, 30 Dec 2026 19:38:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DE31F000DA;
	Wed, 30 Dec 2026 19:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659484;
	bh=A1DvePFXsjl2WcI52a4twTIW3amnSVnxXPs7ptZsxtc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=foO5+j+IqGFbbVgp90PyHAStijWNg1aoGYXQ8NyNG1AYDw+4WrlqB7NPQfDOSc/PE
	 0nP2QgOiD0AwU2VX7tvvn20pyzCDzufVAG+pmW7ENlsKEDM+w+HzIw3mY9NHpMcx2N
	 DHj5s9rUPQqDxlL9oN2qPXgEpKsRYweSoWNaXD2OAmS1OGK+TQCEetfb5qi7LYxtkj
	 7bV+T26j+7eZrqCHdIIxVTOI1L/sZeyg0noBW7Th/DNoR3eZfrTO18t2HX8xtLLxje
	 xSPzNvX1UbNbvDb8C5T9aiWtS9HpPBdykzGw6thO8KjBG/vKfB94ArP75BRkhQ65ha
	 z64qA6AcgIW2g==
Date: Wed, 30 Dec 2026 21:37:56 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Anastasios Papagiannis <tasos.papagiannnis@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Alexei Starovoitov <ast@kernel.org>, linux-mm@kvack.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH] mm: Build remote string copy only with BPF_SYSCALL
Message-ID: <azVdlLsVccLE-bxc@kernel.org>
References: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
X-Rspam-User:
X-Rspamd-Queue-Id: 3FC8C18000A
X-Rspamd-Server: rspam03
X-Stat-Signature: ey58hgq9qs3msbyg6szghbgb35asfak5
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659485-21618
X-HE-Meta: U2FsdGVkX18zq0p7SNQ2Kso2Sv2eogLMXJe8PmUp60ZmblLksMphJMu7mrrXu0upOiYF4kLB3pQyK+uuZD0W/dhb0J6zEM9bMcdVVbBbeR+iTbMuoLFSgIwqSki+lXyvPdIJ3s1aN69JXPZXcD0D38PLkIXWf/lMcK24DNgSLr2cRF/A+R1skEXSNRmiOvNLAjFlY5O7vVOm5kKhBfkKSKfmcyQiGke5r2Pd9AemklRHv+5khnN502qAYt7H74+G37S7DuvTY1HZiDi05Nt6CdS9c3HS3ZQ+O61xfbAnR2ADpmSGKhKL89trtjnaidzb8KHSahFSOzUpMpwJ/W3oVSbD4iP6EWXaVq1xtke+/gsrPcnRq4Hluoc4Ix6EZhr6XvqUOGcjJp74n1tNaBg1Y0mxR8VBqoriFBzIQHfTI/bzrYpo7qm10tvZl0L5eX47ijCLEpW2o76I1gwrld8tSc8IGGle7WaQ6P+wpyJD81iENV1s7tOyFkapXQtAmGGkvIEEQF1/doXcRWlBO9kyhrEy0xVQwy7p/o8bKKhPAPUB9LzoFG5/ReEVc4j48Oz5Ec+7NaR2eOQqig7fNfS4T7m27JHebvGwtyve3qFJ3U0rQiHPmtczJTp+7kWkAffZ4rYmudAEmtix8b3uaUFxfC7lbGyUMkj/COQhDZ30fELvUaB/vbjUlznaN9+5YkGcoKDDNhd2VUeZHnuRxFgfGd52Z36xU5yLn7K8Voh223D6OKUgdezRlW4eiVUymEVj9NgQP55LcJthDJDHPacD2G1L5WcCzYSt87U8SPY/k2Sjv65P9QDNNR57zFBfQfOu8jyJGcxmeqXBc78xRZ0YHHl1hkarLaQR/uPWIV2sVGqYBJDVBDbiQRwkUk1Mbs39YZITIoSRiA+frwSz8MHy4jgvWqIPvs/0CvKbHLDhYc/XV4il11jKyexooder6gc98mbCbzilLKYEagM14c8
 3xJs8vPr
 p9xAbhBaTfbekVvBH4U9zTxsI0rWM56LtZNVnh7QUl6lET+CRaMVn+8IqscHJgSdtdrerM7mi716F/W+z39ojt7+uL7dpAoXSX84jyy5NU1edjIotSO04SJz4jep4QDd/eDP+hSvL6aQjj2FThSsQj0z4RB+1yF6mX0VPQWgfAHXsygNvPYdv4n0hgaH9B50wnu0UYToI+sqIBb9JLY6Nm3yZBeWLLyWSryyDgLoaRYMWc6R5VMO66oghfjctqGodEXJwT37S31/DmEzMiTkdam5tauu7w7ZvFesLKxyX4qut05aiUxZ2jcnSJTPWNiD+pHJayIagwJzvscw3gPLsULoiGBg3V+sD6xY1DNHjGquEFJx+WZBRu7ZPpZJua5L91ZiPZAbz+j+TJ7EBlX71xZaZFY3Qi0HRzqSQOgxUAwrrhzC2PHsqVn6ZRUlSgBCs5fyWy6QrtMEgWq/wkgROIGkHh8CwbepIWwiK8M1duDqpDKXFVzvKBUfip84qAEe0Us9xuuBCvN6BtAPHAA2AXn6P9/QzccM3Xh7qQeCeKNc4YYZAQGZFiRnuf12euo75kKfGrt9a8f/ZANitrFTRK4Ffs3elBuVhYLCd6H/hFg5xVCdhQ67CbRMNqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 12:38:57PM +0100, Paul Menzel wrote:
> copy_remote_mm_str() and copy_remote_vm_str() are only used by BPF
> helpers, and copy_remote_vm_str() used to be built only with
> CONFIG_BPF_SYSCALL. The commit adding copy_remote_mm_str() moved the
> code and dropped the guard, so kernels without BPF got unused code.
> There is no other effect.
> 
> Restore the guard, and cover the new function and the declarations with
> it.
> 
> With GCC 12.5.0, this shrinks the text of tinyconfig by 400 bytes on
> i386 and by 512 bytes on x86_64. For use cases like putting Linux in the
> flash ROM chip, that is a win.
> 
> Fixes: 69d38c792c53 ("mm: Add copy_remote_mm_str()")
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---

-- 
Sincerely yours,
Mike.


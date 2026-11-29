Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E308606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 17:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1YTnMyJ
Received: by kanga.kvack.org (Postfix)
	id A6BFF6B05B0; Sun, 29 Nov 2026 12:10:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1CDB6B05B1; Sun, 29 Nov 2026 12:10:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95F766B05B2; Sun, 29 Nov 2026 12:10:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 757766B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:10:54 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D5E4A1608AB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:10:52 +0000 (UTC)
X-FDA: 85488796344.22.4C96AE5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2518EC000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:10:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o1YTnMyJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795972251;
	b=zcXuJF1K4+pk9PuGcb6I7oZxi8HlZMxf3mjTNxxEx5dd8NcjMmv4x0sisCNEVHxY6/QNsr
	mPo2Qja/WDOZpyZXhLni8JUfO5uTR4fiRp88S4042HBbAY84sWyoiwBAFBbeTOMlBlqEBI
	+5zimgwb4Gcf0ZlgfT5hFxIvHVzDZVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795972251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dv0GsCFFv/rEz2jZQGkAa5/jlCyHjMjnbQ3Us8h1RCk=;
	b=kYq6oytlU1Oy1NSYTIIle5Q4i0kenhW5X3eU4Y1VKZ1pdxuyXLE0/CkhMI9r+bmfjGLpOX
	uk/msDFOxBANP4mffd0+x7Gj+/pu1EeypgB6cPFPa3/LEQ8v9FfpLZD9yKYfQZjWAIVv8p
	ebeeQklyJPTvAkhe+Ulmyl92CCHRBZ8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=o1YTnMyJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0786143DC0;
	Sun, 29 Nov 2026 17:10:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DF01F00896;
	Sun, 29 Nov 2026 17:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795972249;
	bh=dv0GsCFFv/rEz2jZQGkAa5/jlCyHjMjnbQ3Us8h1RCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1YTnMyJYu2Kx1FnPd6PAD+dTFRImXdz2CWCKkIZs57cBSAYT7AjZdv0Lq3SrJ0kA
	 b3fx+hpU0X/OHwMRrZxO8POPLk1/4B7vv9I/E3wK8JLbtIrTJ9gsn+KdgKziv8k15W
	 UXdLKmi+7viMWaT3i4MdOGaFhJgUVlnB2XYMChX2YWshuM36j5ASAJHZ/RZVyYyk7s
	 zvDVqEx9cNw+D3l6PFx1dMVxFNozz5DlIP+3tuE6B+S3x7pbLTf3S14kshxyZV2SH5
	 dsDifr5n0DpFb/E4GJxmtdm4BZWIfzzOHwO7GR1JKC8Xs8tmlJPRlmR6shVOsBbIG9
	 yLfqCRj1+ic7w==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Matlack <dmatlack@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: (subset) [PATCH 0/6] kho: housekeeping
Date: Sun, 29 Nov 2026 19:10:35 +0200
Message-ID: <179597220659.115987.4105340839208849041.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127122536.3708770-1-pratyush@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 2518EC000B
X-Stat-Signature: npasb87jtcmm71ubn4rqrbpkqtzsd6gx
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795972250-23968
X-HE-Meta: U2FsdGVkX19WAmBi8BiL1jYRDFxbsPm4BP1qFr5gy+KGDjzlRKkVwKZZ5JC3NcuLJwrteZu6zhCrpcSMOJ32mVY6SMbEvDfqXGat87XpotXsejU4rbZSY4jcl1BTyOxBDeoXVVQKPLHtusHJ7C6o+teazpnv+IqHpj+V13qh4NkMVrw1aMp50qDPn5a4giTjKyK++pFn3gepgK2HPn1qlPeLvIKMM9LDLxvpdKlDD+iLa+xJA+Rf3E8IwngJtArntnzFfPyQ+3Qmk0IBEd8qo9nioGB6oKrMFHArjea835pUdoioZwQ5tBcTUtwxYd9ggdyMVs1nHPL9/utp24APMqLzCS9oCck2tpHjj4itq9wmtLJuKso8BRyZgY0xqDg0eVAd5szN+vSg/kioDkjr6gUSKhvYyoDHMEc2jX2pwmMrUCRJkRHwESI1I1V1JfsDucGe1ZSrW23jD5vuMSm/mYAXYuO36uO9mBY/kYrQh3/q7kiW9z9e/XtH6v8mhQO1U74keD+2X6TcURW8mig4JBI9REiBSoMM1vxQ/JJwa9pfZAi9bv9Hvfo2WKLLnmeQmWuf2PVTjoDu0IOlKUXlpsb/5hoWzokZeyoKU/wxf7m1GCiaBmXrq9+EEsOL0KYVj1E5COj/f75s0IqFILJv6JWp6Og2kHO33atq+szW/Ii34m+fICe2EVYw4Db5iFkUYK7sstepIXgM6mr5R0BhBv/LeVocxwu0tKNThYvo/GhyNU3+LPsaKjV4pfLXuiFwxP3YAX2oZb4e0g4oEl8SylAUKbzxzd8p32T/rchzt1rgHOfoPI5Fwnu0Our3azBUVFgJZE1Yj7MNyyADd+r7pN3+fyJDn53GPxWSrlJqF3GLN922QCkk8td8NHRfBcCKSEANMVoP8q4sIdOeQrOUyVIRSDXFRk4Z5Dqi++CLsu3lHkYkndYz5YbhdDvEOwIYFAdhMOrPFeFH/TJi7cB
 axKC6PxB
 CGK1izUKIMGjQXbDZTWmh2qxpN+Fg9+O0twpWqUWz13NygNXXw7Gn9PN2DwIfqskTU6bkGB2blQzLZ612rQxcR7YDUE296eGIJBnPFFn1GVD0ujpYAlw7pkkjMYR8FKn4GExnsSDs0/l7DWMGHre28Njw+7UZiEG+q92K8EwNELOkYLwlCZtncMaHthEPnygr+VOBAhGvBKCpJ9rxnAh62k88Hz/HCH+IIFDhIpy1Axu3IrMcoTdZZsXyOtjMHbXGjvXy7WIn7EHzGZ2oHbSswr85knnXFjGesrCYMoDE9+q19t4b4ZVNrPHuVpJok48LC5rOgpPGZdRcEauFMhVl1MuBZtjes9Prl1wOFcF67VMlGtvj9PWryUSKqyNql5rGgJJVhEMJ5rbcGQ4+iSLNJwwkck99NqgESnblYg/nA8tM7/M+NJCP9i6UtBH8fOdqBQmTa4HpX7ZESEbkEDQQqWVyMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Fri, 27 Nov 2026 12:25:26 +0000, Pratyush Yadav wrote:
> From: "Pratyush Yadav (Google)" <pratyush@kernel.org>
> 
> Hi,
> 
> This series is a collection of miscellaneous cleanups for KHO. The
> patches are all independent of each other for the most part. They are
> kept in a series mainly to keep things easier to track and manage.
> 
> [...]

I applied the first 5 to liveupdate-7.5 branch of liveupdate/linux.git tree,
thanks!

[1/6] kho: build KHO objects into a single kho.o
      commit: 3c7a9caf484ed44c71101eb27b63147bb2d0fb74
[2/6] kho: use acronym for KHO .c files
      commit: 50ae3858fa14e2e2f9886d77bd3bb9239e802043
[3/6] kho: move kho_{block,radix_tree}.h into include/linux/kho/
      commit: 419644f1b6e4c660bf27c7afc6e166347ba73458
[4/6] kho: use unsigned long for kho_preserve_pages() and co when KHO=n
      commit: a671e49e2b950ec9ba054ebe53fb9ec372ad3cfa
[5/6] kho: fix kernel-doc return for kho_alloc_preserve()
      commit: 89b624f9d2f0344500bbea673ca15f3fc3d7ec61

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.



Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABDBF606A699
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek0SUe9X
Received: by kanga.kvack.org (Postfix)
	id 1AFBC6B05B6; Tue, 29 Dec 2026 13:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15E4C6B05B8; Tue, 29 Dec 2026 13:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F38676B05B6; Tue, 29 Dec 2026 13:09:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF9B36B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:09:05 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1582F80A14
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:02 +0000 (UTC)
X-FDA: 85597806924.07.9635834
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4E37D180007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:00 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ek0SUe9X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567740;
	b=xI0eS87IjAZe4XRI0UmgIzmWpE1r9ldMW8EM4z1ObwfeiEzIz4PwIX+AYkEIC+HFubrk4B
	KOC8xuC0Npw5U9EJmb+6HYiJ4UZb0F5visP7Fau/2Je7rMJJkXqTuWi4ANBWPaxoQ13L/n
	DYRCB3kOSO46hFnyvmA8uzRAQUl2lw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ACEGJHHzZTOGNWFrTcsxqtzF5E/lvleUIosOMX4M0vw=;
	b=SAZRu//Q4gzYIEfUH9k13XZiSTCou7beR4xZAH+1i/d+LYgsLzk5Bsno1STt1Ns1BSnA8l
	MGW73H99Qm3PJuaybSNAHsRt/4S3JfrHeu1hGOkLY/i2xeLoiMti4yRMPaSBz7ttBrhj4r
	vlKY6gY7Sl4E2WFttODoMioVn0+swGc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ek0SUe9X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D44D40E19;
	Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E5A1F000DB;
	Tue, 29 Dec 2026 18:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567739;
	bh=ACEGJHHzZTOGNWFrTcsxqtzF5E/lvleUIosOMX4M0vw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ek0SUe9XVoFpqphhPQ0WPeyS8yIyb57NzFUpvRAqlp2xLFDPIrcUhD4J/9PMiYILy
	 CeOvbl74PT37mzerXrpr8+0NGgo8oNZUVOJMeuSO9WKk6hpyUud5aedJWd6qChnbr6
	 MNMfFvLdZ2jONrpzp1TX5zUFOM2tVyXICPTsFZgBmdevsaIkTUI9OtsH2bklSjX/dE
	 3KDuPAyXRQjzT2EO5NecRV+1I8B1lGzNm8DHbGQ5wXRaTPieRd4ayTE7pl2/PKWycQ
	 Unr5+kvCvWTxRGkaDT20e5Pyc3FhqQbRrMLsHLCR10/jJBAoiEsM+AN6TYfarQ4xXt
	 jFPXKPRDSq3qg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772924.942462.14458500768882143915.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=350; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=QCAodZ7bnptRx1ikV/5pEAHCx8BA0CM9sSNZi/jdIOY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/czdM0u5aNW4E5xuaxJ1vydS3f3ekrZbe2fB
 eplVsMId+2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MwAKCRC7dyhM23N6
 3ieYD/91L9RXGvGrjopiHA8C7YK1wcTjzpl4Da24SsmaElXLJo02B9i23i235HOjz7fasVYk6OV
 N1ccwjNyUhRwAcE9mGXmRF26CVVVHAzC1AAYKKovrwt6lD69hdFe3KdAnt7v3ZyswKKHFxb7v2q
 m/xaWSaYP/gNsXa1ngUjjdBtYRI3bEeO0qSgkTwuQVmt3sIqMYMAnVhkY66H30bQhdEANx/xNMA
 Upu2dU5GG2DvwiYSZGa6p8m6YauGzQGej6IsLH6/4R6GMFEpH7Rhr/WOnXIJtLTJ9nG96q4m6OP
 dnHDw8ARhDzFM06oZbdNYoQ97rl0TrK+QAmZJphTZr+WTriXDyCu/CL2uln74nYhwWqasE/Ygpc
 RS+crsmi1JwedPjREijU3mEqMme0GOTjxpDHP8TiX+SUiIUuZPM+aHFMuC/f6K3PB5rNpGhTPmL
 W6LlhtcX5F2SWqSii+qV0t2Nl3wEoumeYeIi3tDebggT1MIRbIwH7L1Ds0+XTAewhshru0wYZzV
 oyRGzO65JuO4b8TGrcMye3STf0oqC/hi0b9+EVv1HAKFJCpPaGdrAgagaz9U8w4oAtAeAE6Ay+z
 Uo9eJmJPP8XHIeMkzezz/VH6EkOh+1intJTWWGLSzGAUOAV3Y5pSrCqmryV2joOtvTBoasYlyj/
 Uk7aN9yucLzD9EQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4E37D180007
X-Stat-Signature: a84p3mwjc7j4hbkr8mfwthjcxr44foe3
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798567740-945323
X-HE-Meta: U2FsdGVkX1/VAJiKoQ6rK9mETok2qGqIyiNA2yYizCThSjH/uDckxoAxvedrv3Y8WhBO/43PpW/dK+F6ey/xt5AmloPEU5ezAfNIAa054hvTyVoy5+tBQ6WzWyLd8hxuByHBLzpepLlbpVeUtMuPQ6mJWy+OM3aPiiNHwIgkZUMAmWwH42NqiWY39yO43F+lTM5eb33LP6KrBfTaI2T8kpnSMaxZv/qyTj5LKJkGvdGCv1JUM1D9BMzGatjjHarPptz//6rVxmoUkU021aI7+o9vKCurXeb0J4L6Gx2sGCYB69z8WwYJUzS7QBdaSFzfpeah7S18W0Hmad7TFuRoXzPKnzyJa07ZoNZBzja5ICVNGbABF76u8Cbr8vc0jxcKAq4O4aCViUR6Ei1WdMJVtaWrGYf6K251YEFvnjdK5mWA/sPJMlyTz3P9NpIA/hERpoxfqbAWKz/rwGytNXTZgpHhLn5bUvBrD4U+R6g7pRTUlim8DoiKR0VJaXqgv8AiTCui474eNobm43DTfF/7qOChlZ4XLVnor6ityFbrXQlfHFb3Kz0hWGWnl7VPSnFcNmMBLVrBMgkBvSQdvpVOj/kHQcAkKgEpJmPJJ38lRBn0V39FVSqNXtF7L7OdsODtex1KeZW+YeuU3NTiYtz3fc7ROdowXkzi579MwKXVwOa7DihyrfdTB6/VxYEw9XJ21wkpyMEyDD9ttOiXEfDqBr81swAg02NSVkgb7OMdkmQ4XU5dG6dyDV2Ij0Gc6eIEli7Jo0okiyHl/OZnGAndpV1/qbaIdRIq330xs29VgSa4zhzsdZzgzXzNO3l5CP5kW/ry8WSN7vqN9fGpPAZ4uhdNB2etKa8IpwSZv1u5oszfYrQf5vJ7M54vk/0ZP8kekDoxiAHdhrcW0lcOUi/3M/QC8IuU7Ef2Y5XElKI8FVK+eGcXRgHsOUCth1Jj223NtUOtsQs1cK5vuWxRtuf
 3YQB8f/n
 Avq8Pd0C2tgQ8+RhAflvUAkdEgHhLLayc+jc2gXk9qK3nxJCKUNBf7fUcColTTJw17klNpAyUpZxkAPTHFIRXae5DPGWUYGVbqPd0AMl+EySkk1HRIlYpdpFdMB+Am4OOMEyqygdvxqt68QgllBUmJOwRnCO6gq9R1GpSMLJcnbd8EEVTYitnmD6NRVqL7cHt1uaq0rqxo0IDVlSxQ5a9sl4WuAkFwZfTpQPOC7H6nwQSXad3Jr+TMdi58EZ6XsxDmrullDBFckzzx2IqzA4E6F6jFZK4hOZKReAPCXQDfVeXxNTEftSPn3DQM2m3jmYZY76YmenfJXc2oZl570wop/kNR5vWlGH6KriCqoimQtoBkxo23vgkBCZRQh1pgnQb/neKCCpTx6ejlFX97dp9AJGip7p/GKxIj9n0/CsrJGMhO1V7sHWyqjaRWVtqgSBPo4auvYuQddA4JYBQWKHzqWyM8ewSULWqab/3pPgyqRHq5hfiSYxYesd7aQ2jpkoPakdL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:20:38 +0000, Chris Down <chris@chrisdown.name> wrote:
> Check that each retrieve is counted while the session is still open.
> Finishing the session should count its unretrieved file as dropped,
> while a file in an unclaimed session should still be held.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha



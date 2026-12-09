Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F745606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m641Zcg9
Received: by kanga.kvack.org (Postfix)
	id 4B1AE6B05B2; Wed,  9 Dec 2026 12:13:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4625C6B05B4; Wed,  9 Dec 2026 12:13:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39EBE6B05B9; Wed,  9 Dec 2026 12:13:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1AB4C6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:13:46 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A0709140466
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:13:45 +0000 (UTC)
X-FDA: 85525091610.10.3C5153A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 069E540015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:13:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m641Zcg9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836424;
	b=7Ma1zDw8zk4D1g3h9goNq3IEZU99Mtmxxb9HzDibloldiWyxMK6zUCslhfaNE9VjljvdPq
	1QZkkSaliXTwSC8elFDtR5Dc7IA29x1VRQJdBGYxrzFzI0tCbuUmpU3hbU9E5toJGVTUB4
	voqZtNR41cXaDbeWT9t9g7eRNt2eUc0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wkmTmViChivNWc9Tyy4VeEQrJ0iGLXws4Clt30/QKx0=;
	b=SnhzSz4lgusqdvTB8mNaLMMMe5WX1WmkKk+U/EXhoJICZ2J1TKoszqq7tfQkCcyCbwmiYF
	gLyC01vhXJqbUrUaeD5cr6tJdp76jZpoWFJaWVdir+1cwWfcjA4MsOH2IPYG079DAB0DG5
	7PWg4Z0fuIGb5Pl3RZsk1JgtsghXqxo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m641Zcg9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BF5E60E6A;
	Wed,  9 Dec 2026 17:13:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6071F0092B;
	Wed,  9 Dec 2026 17:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836423;
	bh=wkmTmViChivNWc9Tyy4VeEQrJ0iGLXws4Clt30/QKx0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m641Zcg9XI4NFZH6o8Yw/cQUPLFd72Q8b7ql6uqiYVstWyCsAMsnOsmda60Ipbdd9
	 O6Tfz4oTKg6YF+CGsdXZ9NPDY+7kHRcSjNUYj9HU7F561w0w8/PcKKbCze4epIpqVi
	 N6nIABE9tQrBlymNjVo8D1RNBVOMzvqNLbYxY98zROqZBS+WQgCaogEDXmmp6pg4kl
	 KjXt26dCuahCmHeKqyauB1Uw6/6w14JxLpA/Sl8rDWpoXXdYPceLDcB//vxxwQzJEr
	 u1Cxc9jzNhRDM3ovIX54jS7LDPbmQh7CPdr/gZBYpN5cbirkX6m4p7N2UXKA3/0/Yh
	 x2DHEfhM5HVRg==
Date: Wed, 9 Dec 2026 18:13:38 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 13/26] apparmor: revalidate inherited files before
 taking exec_update_lock
Message-ID: <20261209-obergeschoss-verheddern-altgedienten-35c879589291@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
 <sashiko-outbox-259046@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259046@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: fddgtt5g7qqsf7pwzb67dtm76cxuswy4
X-Rspamd-Queue-Id: 069E540015
X-HE-Tag: 1796836423-355508
X-HE-Meta: U2FsdGVkX196WKcN2H2uDhacUhk/X2qn1+nFjwUIrBeJoM6Qybj2sjVtz5TlGR/Z0nlek6YWWbwYaYLEcIjIJFZAUtemNN6RGq1tItREPYCQnABzLtdV/xI+Ci3LKdK6opeDfmUhHUwLnFAxCepHcsQ+E7asXoHMOBJO/wtU4y2KVEH22hJuCWYvM0rcq7m5nV7g2Ombtob7umAfn15u3zSpZSD/Imv5xfr4OOqFEPLquJfKWuwDX9uhKfWdGv33vRS4aH1EM0LZZNWO7i4VBH+vJjMwopC7R/TvQ6HDt4AnS4P/pW1l4Gf5wDUR6rc/DKYCRL7sRsmz8uap/cF9zmL5hlKrV/UIXg7UzoZj5AFHYvAqWpD42tKcfl/eVk5UN+W9F/pUIg/ku7DJrOfpv7WWzBaQk3GoGclSjPATjrHHUs8s46Cour2riv1kDSAyvq7Zynea8sYCpU7D052iXggOiX6n1UfzW7qnhOfG5QyT5VrToLCmV4z3W9NPdQWuJVLTO5x94b86Sigza9Zk2QPObUoSS8dsy+lKrXLUlWHcD358SD/i7QEEAqFEpcHPfdS3rqnN1wzZy0iqBowxGw8EFwdRdwXo+zDZ+9wNKX5QvkdNP74ksWqTYKNWUIOMS5lo0G1HteIDxdy/ecCvJuZVm+ycuMxD2/jNcp89xa7mENzaBQIx+jl5CWtOQLBNscZC0v7LNHyfJJbAZZnqv4ZsCZlxVn7s//nS+tKi4EovuE4fW8NFxlKH0u+dzT8KrAY+9M0M9wOr6wQnshj5uX+/m77+qgTYMN7rVmSDupSeQAKXVcCgm+DjWiuKn0dhl2dHVTdO5yo7+JjYyNHCj2eaGcUF/H0PGli2u0ezxwCdoiM2cboFxlJkJHIP33dXfL/1/f8+dqh4Fc7qCrhraDGMtlANKTqNqiT5pS2tCy0fQxHBYbiZJaiqHv/HP4JeYfdrnWgYMTNEp27Swpg
 Hbfv0UXa
 wyZAxBUHbNiR42GcI1pPZ6LrjTvYxSAKhSl56z/4AF++y6AxKiQcKvVXeKiQ+v5qYJ3lgW0qOdOHlzWNZaDJg5NHHsWFBZB6t8u7aqUHuIVEJWlzZ2Dy2VZnMjM8wE5jy77g2uLzz02o0A8SczYaC0liOprFLrp3wRoNZyXWDwDTRo3nCvBNr8Qv2vziVO2qHUo6O03/BKJH1ykHKGwq1ms4kMVz1f/XOYyXuxYauGn9vbIHFHONqBkgVBiDlUhyT0S+hruf0NmoUfKsNDRsRt5EPLNwYqaey1INAKdJOQUbJHQ37eF3qu26HwIownpCLbhdOUc1Ae2vpGV/+iL1m0Y7CZcRc2hgjl2nsK9qFkHZjRnMw9zBXHP5vC3vuTKDmPaN560HOOb5VvZ9EkNruaLWLHfZ4BeE/d3Oej02jKSjT2lW733KVt4+XEYSaFuePTxmWPGSDTpBF7J5GJSib2jefKztCRpZJiWuj9QVhnHV59+4wyZ03t9ZhsukdiH/MHayGTbyiq4mqvmiq3i/0bbC5ZrQlMwwE2keM1Wrr2UQR6e9ZJKlGH6YaTBFSy59XCjVbDR3whFMsaq41egCrjEq9VmPsCqoesjkEOKKTq8Tlq62B61bJHtCPLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:27:28PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can closing inherited fds in apparmor_bprm_revalidate_files() before
> calling aa_revalidate_tty() cause no_tty() to be skipped for an
> unauthorized controlling pty slave?

Same as for SELinux. revalidate_tty() has the same check on mainline.


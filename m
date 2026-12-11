Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBAEA606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+mfpvY0
Received: by kanga.kvack.org (Postfix)
	id DD3B56B05B5; Fri, 11 Dec 2026 13:57:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5E666B05B6; Fri, 11 Dec 2026 13:57:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4C4B6B05B7; Fri, 11 Dec 2026 13:57:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A0E136B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:57:11 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 29B5AA83F2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:57:11 +0000 (UTC)
X-FDA: 85532609862.15.2DAC3CA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 52D2E4000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:57:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q+mfpvY0;
	spf=pass (imf11.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015429;
	b=Pulg3w/aVFpV+77AwPH/j3OKCzBzjPCsD/jBvQJTYh61qqi7uYT2h7PySFvNTZwQ1O/Ctq
	7smCY/mYpmy3IXs/FXj8eAR+Q3Iluw7QDOy6r7qy/eZKQGNyE5+0jeQhTwUooVc1QWgfv8
	nSHewFZb2z942lN240yBZ6pRy1MUi3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y8GZZlaXo5tnMtK2tcC+ceOSn9lgL90JfrvYfmkurWE=;
	b=FkY2rk+3lLFWgZxDV0uR+5iOF7/acuMcsc18h6k5sbterZqJL+TR+K991FF+6MRfX0hesZ
	sdTnY6O/uFhx9aXUhkRcfw9TEarY9OchxccefQ9/KLsjn8ff4Cy/1Z/S1WQEfg5UmqUsye
	7LZ9x1RXXmRAyj9fPgkjUEGPe4oYfPo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q+mfpvY0;
	spf=pass (imf11.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CACCF61755;
	Fri, 11 Dec 2026 18:57:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040C31F01563;
	Fri, 11 Dec 2026 18:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015428;
	bh=Y8GZZlaXo5tnMtK2tcC+ceOSn9lgL90JfrvYfmkurWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+mfpvY0bnWsEmWu/3xAXtEyIFdp5Nk5NIC5fHxFr4t/wv6FVuBFT9egk6y8Gtf5J
	 YpX/ovqVRM8zZ7nKQHpcNNm58Rk5Q6Tu8SyuwJihruBuQXFCv2Xsvzs+HSfWV3xUwv
	 EmOk/MBOApX6cTp12TM2OryMnC3r+aSPesZ5dz1/t6b1LhQZ6SK9vYQXurqWeEF6Fh
	 32s6EuJNkSVZzL9TEjFISoKMcQZrjTChYF4Lu5q7ckYaauIzlKOKtBDmPRUoY3zD6Z
	 3Ei7FvxNGYXBYkS0zkvkNOiqgtHj0QUf1LUIlPOewkdd++nrN3GuAvOwF+GUEVyjIr
	 MF4UWE0LJe6bw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Arnd Bergmann <arnd@arndb.de>,
	Michael Kelley <mhkelley58@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Radek=20Marci=C5=88a?= <github.unusual340@8alias.com>
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on x86-32 PAE
Date: Fri, 11 Dec 2026 13:56:36 -0500
Message-ID: <2026-12-11-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179693390501.7.3488757405834672446.1850839084@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 52D2E4000D
X-Rspamd-Server: rspam03
X-Stat-Signature: g7uz5rutnud7fqt4zensgqnpduwr17ff
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797015429-19226
X-HE-Meta: U2FsdGVkX184nK+OfeRdYmjZorV1ZpKKrndC4yop6I9h0r4st2RHr4RqVJ8aZvL5Um01S+dv3Le/Kzi27yQiyDR4CzP6N/85jOOxkgWIN1lvd+KcXHRuyq7mloxHEmJRQcc3HXMqOhsvEGBPLmDb9A2x0OrlGxYkzfo4tOKL0BDl3l0/UrlTI8rPjiDTmuU/iSw4VUDEDrRjxIpwb7TXtOFRlOCLVckCoyC2q0x4aHMNVdNgI845djoUBY62w8K3DTBFWvarPzbIRD7JblGsSn5WUDn3spKS9tWSazYn0L5ut+tPV9CFCqg+YxCnpUXMBEhdeinPyxjA7uyQvAfDwP3YOgfQnTEoDdl8L1tjLtoMJPdrAN6CUQNLr0wYJr2EFqaMrwUO37NYItHJYveFfWMR1BxB4u25PAdJvHXm8kXTZawJvQ1n0gf/zQeuhwNRsu3LIrlagiqW4QupjL11gfPzk4KK/OktSJ9qNlIzMyHTCaKc8oHVn8vztP+0G7o0R6AKi85dcsGQ0wWPFvdmrFuF+UKF/5M9lX1SqI5BM97Nt0QJmBqjGXK5cokT6kReiLVGIFMeSnoVQYVPsRncpaDJwQiPQkzDEuZjASZiX61R0DW05VUIBj7GVROcpA9o29/KeMjeI4tj8xAxOBNn0vgMtQiaH5b3BD/Yr0Ciy5cqfz6ho5BdemILP6o95FlBrj0vt9se6FkAb5Hfw1que8l57GhtQnTEPtKJmPihXyLZZJLHAVtgCwDKomocpbtfGOEHa+2Umn5ZzpEbTpp4ElXH5Gsm20rz1KHlWivvoIEm/Z3V9uR/PKMPUv9+WurK/iRq4yMuUpRL3t4N4rI4o37gZqXOuADQz6qvIZUCw9wiIRGD34Qb+vEUPIKVMIBqAxsVaQcOn2DSkgtGtELCZK5MXsAel2Da7ZCT4RCbEYUSTtKPi017qsaWU2jD1qQg1/9CYSOP96n3lI9Zcsc
 jpqyWeVU
 vazY/YoChyyYVRRxI3c1x4SpzDahuQ+WBeTglKZHYn2UkUmi3dYFLJnoQwposPM/l+2Qer8atgEdQ0If1i4OkmcP4BGXP15RnVO81a7/RsMfi5UNSSk1Ua+oNxvIHqXM6Iq1JEGw5vIywPlWhmMR0dLCSZQBAzrBuCzERFS432WuQ0KTcSVe+g8xDa68KJIIJQFIjolmJx7H+Y/rK+mqTT6yuzdWaKP/LWg2YrpLiYBBY6GbTL8hLDsfiYHNtZm9469CIZ5gBWiVGc5iaLlp/hyF9UhKXyz+8JOnA+bOivFzgi+2H64ff8tpw1qFNmuhGAAO6IPCfcf71zgnvp4MR2s5lf+c48sQeJ/dhU2bFABFrLrX6bLUgQg5L9XcgPFEuaxkjayEy6VLHzGoa9k9AaLQBpxtpLT1zyFEoIbbapsG1UtR0THxuUs4kwzJpht6Ly0S+wBYUnLfrziZk4B94Wi3Cag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I thought the problem was potential impersonation, that's why I
> provided proof of my GitHub account which has a 7 year history. But if
> the problem is the alias itself, I could send a v2 with the only change
> being the email address.

A v2 that only changes the address helps if the Signed-off-by is under your
real name, at an address you stand behind for the DCO.  Switching to another
alias wouldn't help.

The series also still needs an Acked-by from an x86 maintainer before it can be
queued.

-- 
Thanks,
Sasha


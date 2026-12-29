Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AAAA606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMeF/jzt
Received: by kanga.kvack.org (Postfix)
	id F151C6B05BC; Tue, 29 Dec 2026 13:09:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA54A6B05BD; Tue, 29 Dec 2026 13:09:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3F3F6B05BE; Tue, 29 Dec 2026 13:09:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A5D606B05BC
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:09:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D4FA0809CD
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
X-FDA: 85597807050.02.1C7FCC8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2331D1C0009
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mMeF/jzt";
	spf=pass (imf20.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567744;
	b=RebpbpwtzldD/ddUL/9/A+l0cPq5y4f3JIVPGo/lSLaxw2X78mFW2AZq8UpXeEkyFDr0ej
	1Ora+tF6k4BZN6cQcda+kVE1q6en5qTwYRc9cgRuVP8E6XnAtQIjALQ6AfWdOk+orPfYbb
	01WqkswlSIl3zxzDjDoh0MjeLzNSZfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vFlAgcXUsckKLX6AvsIw6zTmwcon5ImKyI1bDUXejR8=;
	b=mq8rk5V1aaQtiIDNlv2daSUEUMtZPzYrgueOq2+BSfDghhA2FdhsV8FaqMtuAPqeUlslnB
	Reve6zb3G4ojuNyTuksFJCfDEcaQZPkbAkTtnjXcWiOzYCymifv8GGfQlSzVuFNca/I19F
	27N34vvo/0xPxuETIYgM77WFs8gYMqE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="mMeF/jzt";
	spf=pass (imf20.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6504243434;
	Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEFF51F00AF5;
	Tue, 29 Dec 2026 18:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567743;
	bh=vFlAgcXUsckKLX6AvsIw6zTmwcon5ImKyI1bDUXejR8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mMeF/jztUWcMT81nHvxaJUf4TF0xluYF+4BtJJiCkxzW+51TqTesgOnzKuycEc8Ue
	 cJg8bFHmqLM2IP6WqM5iu5Jgw6yV0yeBro77JOnoX9mM+BDszKQmifPpAbXqEODCgI
	 1dm8PnbLMjSjSFBS7bT2DX+voH42wysfNcCtyC3ZdlC0fION5XFSywzW+8+dWjuyax
	 hm7pC9T367a4W7CUyAn8SogEoluzw0uvXI1p4TEvGbH7ysyGo4WW0YxfvB0ye7EWzr
	 DWmQRBCMkSTHiKjm9ZSvYpiXGe/keYT3c1xKtCqmsK0vPbUQY7isGB3S05fOCBI7NG
	 nIGT5pzWv1vqg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 6/8] kho: report how much handover memory is
 preserved and restored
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
In-Reply-To: <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772925.942462.3119661172098957704.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=548; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=T2MjGOcTnVpQNYMbmWvUTO08gC7h8iJkh/pyWTEL4tk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/c0CoWJ/VZdxpcNBV0n3QTG+jo5plsUVgSW6
 B8w3UhyLsGJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3NAAKCRC7dyhM23N6
 3jlfEACdvA/avcUGZYmX3HiyJcPGLGVhoNc/gWBgfMNZOctigZoKViVAQ4913x1tncSiUIMIH8b
 r7BjHbVNzJuymPojvCyp+RyQpgxXrbEF6T0WSQmo+3mwuRCpjPc1HXnB/IXXzXuYk36rdBF1SKJ
 FD8G33vKwo2gxrnplhgd4Ij9/N68dTfKSnF4DjzY2wSUZdFstZU0Ic3qdN2Gf0WMm8wcCT0Ern2
 q4K4QLsVPweormZkYvH2d/nkrtDhgP7g37Qna9bLgfCKNiLiwikQ98XgUx3b1pa4p7Kv3GlJM20
 G4XLurryZ8sJquEI+v5hrKOTst8Rt+3hn+fe2Z49dj0LDa5XEFjOvzbWJPfnpe/aiu/QaGqvbz0
 S7OEOXml0NIAl3Dz0XyzwtwCq0hYhSq9wplw2jG43LODrXmQYiL08gvUMbWBg4addPYAAdmSSGe
 /xsMbcaUZUzpXN+juwfDNj7kOOnNe+fs7Q/epLIkTVAiUKqHvUAcku3YE6SARVP0c6HW3SmjKFc
 e4BVhSKiOb2cytVv7iRM3dph7fRDey4uIUMN4ltNJgl6FmgZx2esf/BNH/nRfvewcPlWGBBjQzm
 lIbH3cX3ZzejPasNst6/sjK1GKv+1zLjNdQZ7iIV34ozPOUW4Y5FtO6WQTzZN50+1A1QRldaEgq
 CYwlCaAD9ZcAcjw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2331D1C0009
X-Rspam-User:
X-Stat-Signature: azpy837b1ew8wc6yrzufas883poms1wd
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798567743-318316
X-HE-Meta: U2FsdGVkX1+rvL82Xm4j2cYb6XnzU/8Gn1ngmFOH3qF57r6keoL28KRCWzyRXVeIoXIUI4vw+4IEUjyKoP4JWFqoUwgqd/rgXxTMDNE2wIYQDZQydNHVV6Vv+f5Z0qxJdGEp489xGWFFT1WsAS0FEcJ5qzu/PhHU6WE6KYI2G5m1zk7/S0oxjwwQ9huGMS3EhLz71bXXXIbcy0aQoMCCCkd/Jf9cYGuz9uusa+T4q51hFjlB3so7PSfQTMgRp07oCvaIPez0WD9GHI4JrW1f+XKJqVEwDAe0EqFFbQSVHo+cEMhozC/Q2ODz7Gb4xyF4rFBhUMDBQVLaZcIfAx9jfD6868WBtvEvJaR/uJwViQIn2zi6ulcmstgp+yFuv9/6X+pCf8W2L0zEwmhzVoJVhkO+ESmouZBt74SYFYAxF4nJmYTq+P1Rk0lqqyJwV9MRi8+M5Fq6wTkcN/EM7t6it8IfZI3vNaJN3I73QvGeTtZkF351E13NrULFqKM2ArSE5JfuNlwLehSjeSq9tAf63c1cPD6ZSVYync/pf2MqGwwi7el/shaQvd2Qaa18uM9+cyT2gQnXO4oZP8oHaUoMRjUIMjMUw/dQb7maMkbkL773A9APtALUMYd7A/OxwaR6ivPU8T1PAodfvMRnsVPMres3aQowj+5tncJg8lp0u6YfvMDpgMJGt++KKRphuBBn6vK2/ZoKe9wBgqHaR9/6OwHfnM2MCxPcP+tIC86+/fDlsmN84vuFJJOLVEkSEd+6BW2LNYuOXZDQIuN+gimNsQ4NHu2Ml15qtWGotE3D8fzsRXGKHvl4hxvlOXgGcwp1iprBgS2bUVuUT352CWBEs0eGqPgpcqDcQRV67O+sgzBhoW5DHEtw5gyqoXDPx6nnQDrO08snvcPeUJ3ptB3mTRS4CjIGfiKeigByTW8CPs4JvTyGl7cmdpVSoJyylha+TMQIrmYpYcPgi4K2lWv
 T9l1kgK1
 J2aHQMvyl+/tgSDMBvNOfLCaZszxfAxaySGnKIeRZCPwS4JZ+xAxlMUl8oHH183JyheqXvhXzVbXRbi6QrLtBzP1VlwKZOnl63EoVdKJ+Lkxx+xQP63iCOBl1TEIznWlMVQvr3XK17Lma6QcoYlXqf4rHdRLtAQ1o3c/zvU7HFUxqdEWk5s0weF5AE+vZSxwAAHwlPmJ+ZWKc5FHOnoDOYRi2T3D9t57RG/N079KBsrQvShl5jRo3BJF2lFaAPi1ZXHP0rGoMVO0L221zF/yI2KsO25PlYNC7t7+DOyPfW8h6EBrzdr9+oLCLnZeCPfCyEttjZ6dq6DpHNZaHwXceq9E6lGs10QA7DSLoCBSXshctjk9lPBoXDH7iXGK63+nMsPqpJyC4+jZkQu1kY3I9ZzEIUQAMbwtRl3bcayXByHyCyznbnkeGgshiGK/0ZuNX5dxBZE8Ux4SV82CYuBJDdBsoOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:20:48 +0000, Chris Down <chris@chrisdown.name> wrote:
> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha



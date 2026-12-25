Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5C6B606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 17:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eU4jZdgi
Received: by kanga.kvack.org (Postfix)
	id B130F6B00EF; Fri, 25 Dec 2026 12:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC3156B05B0; Fri, 25 Dec 2026 12:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D81F6B05B2; Fri, 25 Dec 2026 12:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7DED26B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 12:25:02 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5E112A6C88
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:25:01 +0000 (UTC)
X-FDA: 85583180802.03.3F9C8C9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id B9C7740003
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 17:24:59 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eU4jZdgi;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798219499;
	b=sntg/I4NV76ULRYwh7uxtOA6WaTm+bAIzUxV2BsC5D/yz9q/Bwlm/NoVfb2LF5QL5j+4Ip
	EhiddcBDXe1a9Howa2FhjRnXuOHkhvgQ5IsxN1C3byQ8i4qlqLiZtPe3o6g10ut5agPVEZ
	ba3bq7hnBUhtAOzd+yw+6LgsQxi+Xf8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798219499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6OwTuUNUVv0JECVGpKEPuFcLt/ovEdHLMx81Ox2dogY=;
	b=E2NtO5+BQCLJkzBdMc9bxtmKenB3mBHWeFWr5HzKUPyAZA+kRfEGczvM3XsdSyvUMy7Xjj
	RcULYzKAKWkCRNSbV1PdpQ4X7ztsAtLccsXZBB8YRWEizfjiFhHgqYiq+/o3t9alWmbjTK
	zWXEKvkqtnQ4MiouE0hLQm9oIwQGYxk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eU4jZdgi;
	spf=pass (imf17.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E738660106;
	Fri, 25 Dec 2026 17:24:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7839B1F000D9;
	Fri, 25 Dec 2026 17:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798219498;
	bh=6OwTuUNUVv0JECVGpKEPuFcLt/ovEdHLMx81Ox2dogY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eU4jZdgiHPT+VxqXmC1ESaooxFwx95XrlEVrCbs6ZqKXbtxFFZniIeiBNKoERSPND
	 H+cWzAgRwcYzSSJEF0YeHvFTiywyVkYm28z2x2Zqg5xZS95kla5JUj2noPZ9ashw3x
	 1QD6+0CVKkmmX6KSdDUVgEyLwp/x7Pe9MYECrUSwAr52Zb0MKarhHhAVbVGfw8Y54Z
	 UspoVqdJWdRwg+sq28Owq5ub0DNvh8N2f3fux5kTbGyiw2oPzu7hXoQhTQX1UPYZSR
	 d6shEms6KehEvQOzcXROcUlRkM/UKDuyEVow0VHnII41+faZBtWkYMajn8crN2etNT
	 gJ3iXMHL8u1Sg==
From: SJ Park <sj@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC] mm/damon/sysfs: multiple contexts per kdamond, still wanted?
Date: Fri, 25 Dec 2026 09:24:50 -0800
Message-ID: <20261225172451.130483-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225090511.468301-1-congnt264@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gzsxzu5ce3wqb3t4e69dssm4gou9kdsh
X-Rspam-User:
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B9C7740003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798219499-343943
X-HE-Meta: U2FsdGVkX18nBxM6cvdXUR8rkT8BzeCRsBx9Aescd9J7rsCRxWrS+jDn4W9VX5EIis5UpV4j8sSF2S7JepRANRG4lJ+dJf34q/2M8AHJ4sjyiH398vFFH9zprqxj0W00PoilmVr481q01ige/BXoCH9JAdO1f5KqEMF5JZm0FQjCbHCt3OXH6gmLvBTwDe/+tdQPNcyMXZntOCXWuVSMHL0tFGqWm+oE+lD2eYOLKH2FZD/Gz0vanKh8ZtKpmYZ46syK+FgSP+2aNbIABq7lhGAMZwamrEMQhS7JT++dHqvZyDEYLOajlBD9NNq0D2r5LLNaneItus5ZzVSe8uhsc/hw8/N8NzlIAP3NDEWtCUdv7WLm331Ou/sTUgU3WBoO/xd1BZv446pRWNjR2QYAtITxmd5f4VzSJliQRFfwr/4Ct/6egvysDzn8f1Xq3Gk3H3Sx+6/YCl2oUCgGDPwxwrBjk09uC7e/uhNWXEzF4LkdXSQkdiVLtoVa75sK/cezl97SVYn+n2W2xIMA63LFN8MH63X8eQm4r70z98lm4XgmEPMy+6ZyMLEAo5h6YSyz87TZwN7VbdhxLWOcoL74mTRBf8d/t46htdLWMiP94F8fCL2YglexVqjwxNDAoVJtFXkHjBhSLsPJ6ZGJ7gY07YJ9M2lpjCaJuhxkben/xRUBkF49VD/GJFx4iUlkaClLyy4wd/imTpQXEUfwNDsYmJ5Y0mIh90sjUdN041WwN1m9SEVab3Ab91ddLap/FlgaRCwLswA94JTv0DqmUcoKuNblnFpMitxaOMhvhO5bGFzcA0LMG0IuDXvfLBqfx5bapMlK8hLr+RNDVXyzZb7+00EkkYVpZ54g44XKjR4bmdCAQQCSpUjtbC/d8gREHLx1z+NXFSNOG6NJoC5rvrc/iiNIiG8dLWHhjm4I/y5zwt0qKNmAsXGXi318FsB1STSRmkWhcEMAMEiGjL4Yj+x
 63sCKbY1
 2oJSDZERpMyHL/zb96/QOR/XXSSEtd26DoEFmFAIx83+/niQl0gyVZigJITEb2CF03tFMzypFsAZNT6dSRgq/Uc1RZwU5YZRo1VTdnthaISvwRtJGeP9ce9d0MRFLEWBSolpZrvvn48PZAEDSC/71fopFtECnYl8itR2svZOiDKcyPZjsvBb8SUSfepyGUd/IKCEqYgjwKEYauCMYQXiOdvWIqOsLpSgSm+OSs+OKgtIfY0O63Qwe3+oipTeGU8LtGvC2fuEEI0tooOKT1NnjA5WvbFEY8XaOmkjfS9IxHTT44vicblFf2LNBN36oV8Aj0o3b1rjIt/aKIFRJSogAJMQRM3MX03AQI20RrJdo2pBZzkKOOCMr23zmH7DX3FLsjnEIg8Giqn59ZchSRXhT10Bb0Z3WtTVOou4qsvfi5d8YXmnIMJYTU+Ql6p+GxKdyZBBKsQC4LwgK8rkXu4tDKinNgUg0Dk1mTwMGsODcyu4uvFJggixTjNKv4au+SQAZiYUMYDKeG3mJtz4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nguyen,

On Fri, 25 Dec 2026 16:05:11 +0700 Cong Nguyen <congnt264@gmail.com> wrote:

> Hi SeongJae,

Please use the name on the latest MAINTAINERS file.

> 
> mm/damon/sysfs.c still has "TODO: support multiple contexts per kdamond"
> and usage.rst says only one context per kdamond is supported.
> 
> As far as I can see in the code, every damon_ctx now has its own kdamond
> thread (ctx->kdamond), and damon_start() starts one thread per ctx.
> Multiple kdamond directories already allow parallel monitoring with
> different parameters, so I am not sure what N contexts under one kdamond
> would add over N kdamonds.
> 
> Is this TODO still something you want?

No, not for now.  I want to do that only if we find a real use case of that.

> If so, I can first refactor
> sysfs.c to be index-based instead of hardcoding contexts_arr[0] (no ABI
> change), and then lift the nr_contexts limit in a follow-up series with
> selftests.

If the TODO was confusing you, maybe you could update the comment to clarify
the context: This TODO is only for a case that we find real use case of
multiple contexts per kdamond.

If you'd like to, please feel free to post such a patch.  Note that I am
holding review [1] of all unurgent patches until the end of the holidays
season, though.

[1] https://lore.kernel.org/20261223072347.65676-1-sj@kernel.org


Thanks,
SJ

[...]


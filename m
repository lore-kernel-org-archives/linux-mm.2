Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F342E606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfutfnTl
Received: by kanga.kvack.org (Postfix)
	id E4BEE6B05B0; Sun, 29 Nov 2026 14:36:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFD6B6B05B1; Sun, 29 Nov 2026 14:36:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D127E6B05B2; Sun, 29 Nov 2026 14:36:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A160E6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:36:10 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7A8CE1208DB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:36:08 +0000 (UTC)
X-FDA: 85489162416.22.02DC4FB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id B94A940004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:36:06 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HfutfnTl;
	spf=pass (imf12.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795980966;
	b=5GCvkw5wYnuHHkrw0QpbOADHtP59SW+I/NkVdEB8Zuml0KjA+13q76DmjDe/FwWyIUOMr7
	OTSoG1owK9jVL/ZW5mAZBJ/6WyKZYSGKspPRWPnwQP1djiCOFU8E4nDOK9LjbDFHH07+Jt
	xLVDYnnQ50/ZCZiPE24Y2disSsFl2Ro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795980966;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=08CGRL9FfOOAeF5neVoaqLyqKTV9TuCv19Skz4yI0kw=;
	b=w+ugxLPRIUlxHA09FQRQ9ynwgbD7c7G7fZVjj/xaxg5W8Kwrgq6lJghD0I+mLpx0sbAD35
	MLW9yTS7rEr44/q9zCSJaXmQEdjSfk22fmGWdXh0CbOIkG5Zv0zK4vCBfaYXQGGAOydyyT
	deEKQQt8rmsBLGqITV/PUDbUUeOKgVs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HfutfnTl;
	spf=pass (imf12.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 613F9618A3;
	Sun, 29 Nov 2026 19:36:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10E61F00899;
	Sun, 29 Nov 2026 19:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980965;
	bh=08CGRL9FfOOAeF5neVoaqLyqKTV9TuCv19Skz4yI0kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfutfnTlMbIZovnbgXAjwevBdIg2/GbR/CC/DBrEo7MZWYpVZh/yEqcozUwzhFxZp
	 1nztPCisR6LdWxfpxtgB18cWD3JLcGSDUo9c4ztzUmd8neOa9v7fL21h7oNiBtyKx2
	 BiucH0IGszRsui+OZ7VtuDSJ9H04Y/LIUCT4lGH+QqHbn7JAxE4hnHXJPRtVcRAe9y
	 jZ/UnUy4SJ13hPlmjhhhWEXGmE/C527dbFDOV7qvOImgY8lvJyCIBaUzsewHlF+Iv7
	 VYxfE/x+7wRbdAzTB8dWJnhBTz1Fe3RPAsIiD59y91P5SuIGFev+RLk+yAeFe9PQOL
	 wZaOAsMS7HCRQ==
From: Mike Rapoport <rppt@kernel.org>
To: pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] kho: fixes for kho_init() failures
Date: Sun, 29 Nov 2026 21:35:58 +0200
Message-ID: <179598094813.133688.15106133797591477834.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795835884.git.chris@chrisdown.name>
References: <cover.1795835884.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B94A940004
X-Rspam-User:
X-Stat-Signature: rz5y5enw5ac31mdcbdxuoz4wznx754oe
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795980966-667288
X-HE-Meta: U2FsdGVkX1+45fNQtEhX1Hphg1nUjmut4RD5cD3sfsgfLrUnAWRbiM+QF3fcRkSaD/5J2rg6ta0XK5sAAV8uvOeJFINzBDXrJK0QRPOqeR78UnGOej85by2pH2LnVdkcfCVXfB2bgpBTaRheUiv7p0XGZ2aaQXo4NduQRF8SIk7lpQf5YLszRdWXAjy8iUa6u+9eTB3kSQfcyNSR4CwztHHj2aT4D5zZgqgdN8iJAy081agIrk8FqU8V+CAsv4iSX+/n4p2Ln7vVdV91a7mvWy0Exryt5Ncjc6HVIfOaw9d0bW12DhCjEKo9t1q2Y5Wko2EEh9EMS7r17jAuIe9LQ0xT/B7ShWOwDjSifgi9pEX4+YCTB7YzTLK0L/fiO/wBlIZPPHauwBz13w0wAeGJmBrRLAoajYLdrrJ+c5v7BNqkzTawEqVimhMEd8J8uuEvNb0nUzvTrleT93KSUjE5zub6gvDDzQgplfLYGhu2kP6FbDyPz9XHr/UYudjZtdhM4ULMzSaS8XCaNV7P+i83ORT2wVZFTXbHTcsJy11ExDxfGwHurJkgXi57BOb7pvu704hDxneet0fGL7E+E61ysrScBuHRA+/TLj8EurVkJ+VREe0geL0ceV/PhGVEzbQUOIRs4o/syBds6kFanJT4zNM6fs2lQ+pjuP+Fb8PojPfcN0noT3vrtDW4hxH/HhiXNhV3ZQtvMbBFiy/vItJ7XsLTc0GfwXi6A1Wa78365+wDG3vwwtjmuuAlAm8Q7eyC2/omIh/c7JYrg4dasXQCshN7vDbPTdpqvSgYBvzdH1opR4aUVUvRsSqWwZvDwmU5Cv9zhtot3MoV7GliK0k450OfYW90//y6umXi4pb78Z3z+e0f1aoWNaAYSZe83KY+m0gMLdn+5kVfOV10FDFYzTuAJBdzgYCrkcFPnybyouZKAoAIwlUaXaLmQgXSsIVB3j9Qd3utZTqRCohjse1
 yd0t60D0
 L4SW5JQ/KIN9sP9rVYHrHo6MmHwmwR+5cwY8Q7MRHpqlQ3E5cyKzELBAsaj82BK1Yvm08P1XokLfxTtRQQ/1k+jvLOZ6PkghzTn0xLbWjDv4Mm7vasI5+5I1GI+PNpM6nbyWIldIghuH3GwF8OeHA2sPK9UEqGiVgJy+u1stJ4ViuXia7WNoV1k8q+gYEEfw2v8FO5sPhErxQw1BIniA5FyHT8tfR6GNq4ZxwpfGbZ0ELac6fzFlcOGSoheAztgm/Do2zITlwa4qnKFQuXe9BLXn3PpaqiKnjIkkcX+gPGISZYNQrCAOkjEFfPtJakbbeFW2jCzA9pus6u5lVGnUheJl0kchnmeDd12RfEKxQoXahV+gWo2tvH7fp5TfeL3KacX/2VkgOA1TnH1MfEGSD01mT95zr4vJpwnZ/rgZgrvdgu3dh+iWBfj1iaoLJVHj5Hluw55SIOoz3K4GRaU3UNeWtyfjv9ef8tDDR/fRr7QIsifICQb66NYn8NlkMcx6exXWk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sat, 28 Nov 2026 01:21:46 -0800, Chris Down wrote:
> When kho_init() fails on a KHO boot, its error path frees the bootmem
> areas that were inherited from the previous kernel, even though the
> running kernel was loaded into them and is still using them. The new
> kernel then oopses in kho_init() and panics.
> 
> The easiest way to get there turned out to be debugfs=off. With
> CONFIG_KEXEC_HANDOVER_DEBUGFS=y, kho_init() fails when it can't create
> its debugfs entries, so a KHO kexec into a kernel with debugfs disabled
> is enough to hit the panic. That's a bug in its own right, because it
> means KHO and LUO can't be used at all on a kernel that has debugfs
> disabled, although nothing in KHO needs debugfs any more.
> 
> [...]

Applied to next branch of liveupdate/linux.git tree, thanks!

[1/2] kho: don't release incoming bootmem areas when kho_init() fails
      commit: 0e88c65680e2d0afd0abc557d138aed52ed43593
[2/2] kho: don't fail kho_init() when debugfs is disabled
      commit: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: next

--
Sincerely yours,
Mike.



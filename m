Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13016606A692
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1uRnOiP
Received: by kanga.kvack.org (Postfix)
	id 1A7E36B0661; Fri, 11 Dec 2026 02:20:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1593C6B0663; Fri, 11 Dec 2026 02:20:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 095E06B0664; Fri, 11 Dec 2026 02:20:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CBDC76B0661
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:20:39 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 53113A09E5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:20:39 +0000 (UTC)
X-FDA: 85530854598.29.CCBD949
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id B309A4000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:20:37 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q1uRnOiP;
	spf=pass (imf04.hostedemail.com: domain of patchwork-bot+f2fs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=patchwork-bot+f2fs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796973637;
	b=Nu9lP/xQOg4mFEYLLuaV4lJGjAhoom5qUhHQBcoCDRxQSKSdK+fjD8lK6MHOgSVKFLk0H1
	/H72XD7gBnnX+GpdV4MFbctm2fp7wBYNvvNZ1vLg40hSzfaphbu/jWhG3Gjs7ifkuzyqOy
	CFXCvl9l0oMhJ+lB3AC82ZUHx5QhKlY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796973637;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=;
	b=jj4ZBvLeLGwmyNZgRm8FH7T4+e01AkTIDPZfy+vOXa6mXPPdlHqG0rDkT+0uhTMTtU21Zx
	myJIuZMHYnE6NJsO6yETDdPvW2HbYgTWWmLed8Uf72iaiIzptUfTvCLJj30YCTjiW4OqVQ
	zaoMAUKjq/vjYD1zKFoXrYdoJ+/zvag=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q1uRnOiP;
	spf=pass (imf04.hostedemail.com: domain of patchwork-bot+f2fs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=patchwork-bot+f2fs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B1F4459A5;
	Fri, 11 Dec 2026 07:20:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E044C1F0093B;
	Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973636;
	bh=2W2GblK13TRha9QIdbPkr+2a3Nu0R59j19359X1tSDI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Q1uRnOiPDc1jswagrKdTgaowTmIsbChBHIYNeaMu1D4/xgs0A2xjLoYSsWppi4VSj
	 6kE/8UUSVPio/SlqiyiAfiHDuxC16/wyxr4FKeAVt337Pg0fBpKqvUEFk3Fq7gtaZa
	 xVVHzp/UybYneJlY+aahiXvvW1MjqFJNn6EZs4Z6QHoro5T7NwnMXr4mtwnP3OAHTo
	 2g4T+/PKNyNQifnNtQNUStI1TSMSr2t/0jZzd5Hbx3oNZn4KI36uBPnS7+o7BKg6hG
	 FitQWG88QF+RNa2pNBP2fbwKCbCF1M0AcyOIoc5EAZVgi6MZLxQC//csaQIqJ7c+DM
	 K+H6suD+hNVcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BB8380044D;
	Fri, 11 Dec 2026 07:20:36 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [f2fs-dev] [PATCH] f2fs: let memory-failure remove poisoned
 page-cache folios
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363539.4142832.15933189603361923739.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:35 +0000
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
To: Kurt Lin <lylin1023@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linmiaohe@huawei.com,
 linux-kernel@vger.kernel.org, nao.horiguchi@gmail.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-mm@kvack.org,
 akpm@linux-foundation.org
X-Rspam-User:
X-Rspamd-Queue-Id: B309A4000A
X-Rspamd-Server: rspam03
X-Stat-Signature: jrjfc1371tf7thr85zqighi7fbzwb4jt
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796973637-388727
X-HE-Meta: U2FsdGVkX1+wFfTHVSMI0I9tGy1xJbLqEBkdHnc+Qr5iZwa69/1VXgZadZu3fzbAIxQsD7jNaKc/+aJyDYG7HdXxUZCqkEnAuSUZAa2o9Pw7FSamg+Ffrsb8y1mYDjOLR7FPeIGCK7SS6WoOrE4JURTbPEh07IuYsu93hZI7OnYq8EzxLvD7HzUhnj7B5F9ZzY+pNaAE+/f32K19RCMsT8R25B9jO1Lj7+t+8Y1ewoRkMgP/+4iH9mhyt2zMUTVE7IG6IHT90Ns+W4263TWHVuekPqNPvXkDse2xEj/19s9+eZm3v79XnNJjpuEDyFdZ3jp+CTpGCAXrXGK2wwQylml986JR9VQYPPyYjv/gPNWoAtWeo1yb5iujhaEss3XSHnih6Lko1WQ5oq3RV424GDNILLTwBy+yQ0MJEJtMWg2GKQcDWqLfvlpnaq4bqeDYBdXNVSVcZ0CuvsBBbqrut7/7aJ55FvhnAXkl0C0xXTqNXL7Cjd2Hj6ha2Yq2+6tfJ5lCT70bz3EU9ZzCHOkdt2gPLREKyS/mvKi0pMEK4HWCxCHADAlC39B9KXt5XnX/ivLKa2Wz1leFcSSmflK0f1o1oRshrXFeKFeTAZXdRmZ7r8if/QyslT8+PKc//bQrg5SdP3c8016mNIjiCAILaDF1M0bJqhpeM0Mu+geR90pt2GaI7l3fSwx9YBfLzfZCRsucjGWXTw3sneeuQrsOWQNgSqMUBmJsBT3WZIjHscf53Dk3l2lzA24HIkZpAeBzSPLWir8Y/MP0AScHR9dTPLY+OPN9HZ52OumIrA/SVTCAnBOyKr/fhSxRMt99x7G8/k+CIqu3HyebkjR9Vjx4phUwxOUoeskHw0VvHQlTPMTbhjsj7B23k4xLUCqTZu5WyvtVQyDVOX9zU8J72zfLu5FzkD81UrSD9k1yxSpg/Rxb3p7l+QlKKYTKT1QYZgH8LsknuAEBTuob5IMRL5r
 bbF4enjj
 GUZPSRSGq28RIFCJ/3MC1T9MSR5tLsFqOw0k9EM2dTfGKcNbmmDRMhUxrKtEkOUkO9Ykwr4AfW6+6JoR59789x6EOjVKi8DW7xGCtNcWiniffAvB7Z7UhPHtr39FWmhM+qum01/1v05C5HnFlXpMFqA0ELdt0K83nFs+gbu4l9WxaK6zspFKwW45GFcpv7PuUqpbCqhDKTd9XUbNW5aJvQfnkRx3nZf+XoH8DdwSo0DTegq8pyF4997o+JpFPlDLfuRflZ4CnmHLEiXBwNRtxGzY4AurquNGbG1cgDqQcuIE/BA1dKGx3Tk/Q7Fl+uKTjq8G8RnIr3aAA6eVFaqbmoAdM0OJ6eVXjfc6zBsmevl+ImuQJjIyOEijepps90muKjFNhTuCT8lrxWqKwTOxV1Q8kQ7/AnzF2884F7qb5qldQPPhiWm1EpDp0v4y9eT1IVskoREm3noMeL5oVx7ciQ4S83mgxyV6imL0RB25yku/yE0oIVXbPWVhNb4TNmmolV1CmbCtCYHGwHzDEedVSEaS5S8f51UK8Cqlf7ty8j6vHAgWq2XWGnPOkRb5RmrCIETzMXnm42bVdLR8SRC0qSrQ0km/vLtSeQa1CE7bmSkDHMtlyB+LIikW5+B4NkBLIJWzRpKgwJy6UayzG39QDIaEk6BamKbCg0IyQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 02 Dec 2026 01:15:45 +0800 you wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: let memory-failure remove poisoned page-cache folios
    https://git.kernel.org/jaegeuk/f2fs/c/108bb79359fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




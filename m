Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0129606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 00:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgaVDTNw
Received: by kanga.kvack.org (Postfix)
	id 83F4B6B00EF; Fri, 11 Dec 2026 19:00:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 817DC6B05B1; Fri, 11 Dec 2026 19:00:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7531A6B05B2; Fri, 11 Dec 2026 19:00:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 534A86B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:00:10 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CF7361209A3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:00:09 +0000 (UTC)
X-FDA: 85533373338.03.4644BBB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 272392000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:00:07 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IgaVDTNw;
	spf=pass (imf31.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797033608;
	b=7ZQlnboaRqI1go2sA2m8x8Az83jfmJuGbQPiSZ3gN9qhnVK3g6B7yvt6ivYF779sz8MvzV
	cVLfj5nF2GK2yfkB87cC5T4mTEa5JJBdreFIsmgWTpRDpofqDYME1A/mSWsReV55hsdpjt
	Zf38N2RQK/jRWRV8h0EYejo25vZGNIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797033608;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FSENZ2fEJMF3PIY34VKsSvCQJwsUKsFrnck0kYCVFdc=;
	b=v2eb5Z9jDLyEb5NlhhC5n6/ZuUKP8ujVxRPK2iJVtVM5S+dlszc7Tfonq+nQdFdhnmxK65
	X+rr89Wld+YPa+FdsX8gS4bKvtwmmF8bQx2YF+wORUgoM7q9kRCAv8PT71TgsNL7rkpgCF
	B4rdDKHXgvc/i9bWcveOcVySx85XohU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IgaVDTNw;
	spf=pass (imf31.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2433E612EA;
	Sat, 12 Dec 2026 00:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87BB1F00936;
	Sat, 12 Dec 2026 00:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033606;
	bh=FSENZ2fEJMF3PIY34VKsSvCQJwsUKsFrnck0kYCVFdc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IgaVDTNwzKbvBTVwVy6pP3hp3FsqdtqtjtOZ1WvbbAvHda3TEPueLO29xyE5aCepo
	 Zx31H3mB8pnhfSPYYFgHQM0UHIDi6+t9ZjzHUO9Ne7CGI1nN3+P7Ko6k4T4Azy6e9b
	 pk0ufyCAktFPG/AIbHY88OUQZBsJP0VgldNtv1hHsG/Prf2+sDVQF3wVHgJn813Oif
	 wtrfTuh4mvjUBmbikBbIWAW11nI5J1F6PLwuTqhxGK31Xa3CUKrXR6rE5/NRaWddkV
	 e/Qfg2djmzcZWyB4x3Eh0Thp837YRKiu8ZI1mKbMznJpfa1hKTZe7o0pM2+ajfSFnw
	 STI81Fykh6OZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D173808236;
	Sat, 12 Dec 2026 00:00:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179703360516.1032468.6179291970351063375.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 00:00:05 +0000
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 bpf@vger.kernel.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name,
 acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
 martin.lau@linux.dev, nathan@kernel.org, nsc@kernel.org,
 linux-kbuild@vger.kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, llvm@lists.linux.dev, linux-kernel@vger.kernel.org
X-Stat-Signature: du89aquig9hz4gg4ye8nr3bf8oq9w74w
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 272392000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797033607-934381
X-HE-Meta: U2FsdGVkX1/1I924Jji3YE/Z+BBxzVgH+c5cTwYtza57khovnl/fbA/Wl4JX5ygLcqx2PKX2Xa2l/s9WEgaBOa9Ur6EkfqiU8cfG7U2RBQw1vYw42q8dwwcVDMP7tPasVcgs46rOUBVaYA9sSoXSGWpQSTV5NSDZLk8SDmZ5ATpHqJr0fxARjZ+oPYUaQaMXkk3QJPJLdLQQVvqiK71JDNKmmwIcc0ZdQyriQiIlzeIFimMC4cFJaPImBfPDK2zliHpkq3vSumFD38Dgz1qMu7ETdHTnRk0Z0YA7fu0tXXq3ozKihkcV9v7GOuEgPjY/ziCkFnNfA7XL64Q2JRcjGa4tXD68QhjO0/9H8QLE8zQgPZh58nEp8SCacogqIwOev9/tRIFY/6iydVuPLtWhZLePYE110dhH8DCh9Pcm8U938TmYkrZpKm8Bgy3RdNhv/BqV13ri7xvOumvw5z6+uc0csJ2lqjKLTkFI3EkKmfE+klXWlX0u3iud2nKgc3rDr6dGhh8aUAOFp/h4z5pheaagFD8vJBEA/5s0of+3Y3nDV9pDwFIYdgT3k0EQtpLnb3HvEHvYzrzzgHjZ7clF9puvaaKk6OeFW9337zPRaosWuGQZEB1837XiDW/0ZJW2F2+aBz9omPqXlsuiUbcVIaIUz+oQ+aPWgdsbFng1wVy+3LFGFZaWKMclGV9IL1bTvHRX7QCvIuBpNrG9DoYetSRMu+C7qRzwrLELi0SSVhP5tH0a81Bu2YqrEc8ewMAu8yAn5SkqBlQxgv4XdCRzkINcCwKR8ueac9RdAw5Bp394XlOvwkt+0jH1etq6x53S9OjZ0mK3Ga2oDCOcaiTpQqOnQE3x7LNThYQOzR4qd9ZmT7mVfuhbbeIF3+DQFxeDSOKYJi5ad61sFpHbWKZcWtI1iD66Cq1knf1cmmy6bT3RflH+tlKFA5w0/VIK5U+kgfHSNEas0rz5YXisoWB
 EO+pSUhg
 +LMbBvBuReG0CnoG/FUUk2LzuBythIW9/DrckFjPoz5BCb9TrakBGGNDr5rGYpcb8/sHQquM559o15pvQj5UQXxHUUm9MFwaZWA/TaH9Vn0H8defVOK38JOOxIBIIR2nxFA+iZdep/H7AeF28+QfvvTdZKb7jd9h0D9+hfIG5DIo+MDEFKsIYU0Gu9QUhjqoN+JllT2z4bRRnLWjpKdy9TL2PbQQTgzmc98fdbKHklza5IpGhC93gaXHrDDT65pOePoYJiU6NwPrWUZIHi/fF3mjEvixOyKVQawit6v5rw2ZdC2zPoS5bTkPnsS1XvgCCagO2kDxS0QaB48jrZGJqE+sBPgkKAZD0mDkwpU7CUY/lw6jqdCGiogztE2fD0tm0NRAxBgYdnuY5suQM+BF0WYwySFP/WPSha+O1q7uiFiZLqVUBtDWRwn0aVn6ub08bdeKC4rL0gxA8n3KQtbrRUthJUTJD9ir1lUKJGkIhKniq+O2FJggBRtlGNWFc+Km90A2oz2twPygJA1weK+AhLISW9mcHHVwYva8v7cjD3aBGL3by+Iu6c8Ka7FYVetSuQ5zUUZnZyVNyyVY65Whwg71nzK7KEXJrTevdf9R9vLmPYdo4opgwT8JyeuTUxKMbeKGfMdOBIJU8UR+keQWfLjd/k2eo/ER3jYcR0XhhrrdmCzb8JJZfPTZmQg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon,  7 Dec 2026 11:26:55 -0800 you wrote:
> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
> declaration specifier position on the variable's own type.
> 
> arch/x86/include/asm/processor.h has
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3] percpu: do not put btf_type_tag on per-cpu variable declarations
    https://git.kernel.org/bpf/bpf-next/c/a529b3e3a518

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html




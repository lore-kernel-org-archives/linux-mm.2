Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87ACC606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2Q+WfAS
Received: by kanga.kvack.org (Postfix)
	id 159226B05B4; Wed,  2 Dec 2026 17:20:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 130526B05B5; Wed,  2 Dec 2026 17:20:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 046886B05B6; Wed,  2 Dec 2026 17:20:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C99106B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:20:31 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1C5121604C0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:20:31 +0000 (UTC)
X-FDA: 85500463062.03.5F98D0D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 739024000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:20:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c2Q+WfAS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796250029;
	b=7ldM/2rOZ9C1ducyP1QmaCgkXBH0LxJh6rvsoqphGY4Z7gWJ6QqWfQS6M1Jxw/hDqX5i2u
	4GUFGwbxsTinXQTMRs/jpb0zAPvtpCVhBhWCZjSMY2i5XasuQnRF8/1n4U7tHNnaIW5gN9
	50d+RA1s5Hx3/mu4bk5TsnvyTgts4Ug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796250029;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iXcjTtDQTiRQLfr5aSPT2IO6I7rQzOinFtcUFzkm9bU=;
	b=d29MyUsBm2DiWSFzwdnGsdC2HvRTG+0BrSza6BzwEZxpopAhSP0dKJkL6QtgRmTGsRTSK0
	qq8RkpMbC3sFRUoovrjz4hefXMqnczb/M9hMdEz+EXGQqMhHjwoqJ/Y1pp8tv9wyYj0UcB
	mlO+qprkpiPXDJUsUzuHz81uHOwfTQE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c2Q+WfAS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FC564391D;
	Wed,  2 Dec 2026 22:20:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C9C1F00896;
	Wed,  2 Dec 2026 22:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250028;
	bh=iXcjTtDQTiRQLfr5aSPT2IO6I7rQzOinFtcUFzkm9bU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=c2Q+WfASokWpkS826cDVdUezti3wtGFUd3yv7yP4BaSib6KEm+JUYn8R0qaro4AdB
	 pUZscnwmwcb555eXbeWqX1M5PhqDWa/R3XmBnvV6NCr2pEoIjL1bLYwlA8jiB16/C2
	 YetjIKhaIDm7a0mvkPzOfTY+1SLBfNBnbnZhAYSKvfiqGjOA6ZxsGe1qL9DnnnthuR
	 AT0QxkW90b78AjJUviXxKonGKaShtZoaGQIutN72n8Uu3COURJvj2cov8CngQsLbqU
	 YaLJYj3Us15IVoeLD5DEQ4bOVg3pPoLPOit16iEq7cpfxd5WmJzzM8S0JMhjkC4XOa
	 nKYQMfyddLshg==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Kees Cook <kees@kernel.org>, Paul Burton <paulburton@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, Konstantin Khorenko <khorenko@virtuozzo.com>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261106-b4-prep-vstor-149847-binfmt_elf-enomem-load-elf-phdrs-v2-0-1c8b7b1dae5c@virtuozzo.com>
References: <20261106-b4-prep-vstor-149847-binfmt_elf-enomem-load-elf-phdrs-v2-0-1c8b7b1dae5c@virtuozzo.com>
Subject: Re: [PATCH v2 0/2] binfmt_elf: return the real error when program
 headers cannot be loaded
Message-Id: <20261202-getreide-trollen-ledig-e3eed802b03f@brauner>
Date: Wed, 02 Dec 2026 23:20:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b
X-Stat-Signature: hi9n6jwskckpao7yy48xxjrxba39xokg
X-Rspamd-Queue-Id: 739024000E
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796250029-859866
X-HE-Meta: U2FsdGVkX18tbaYDi6akpxy2Y7afSsHuCmsWx19+anB5KZFx9ox+zMQUhEr+qFEvu653aS+Uawki4oVbDWqNFOIvinF0oEuDJRAi+y7QZ5xyZ7yQv+wvURq0KUZVbJQfctI0Vmf5WQCqWvF3jc0ObTrLX/OJeUsAMTeZkiqLeAOV6bvdVlHakDvmjqOJy4zgfylC0nQ2MeSD8kPdE0DVpqa19NhA9KnrslJ9GXrXbDzKMfDMItKoTe7IHR3AVQzjzSAPMgAtbCDLIoHm3BXVLdHYhQ12cjNFSuGbjE2tL4tieOS9TlBqxd73dD1cUGd+1EG55NDW/eaD/pDb6SajqUwvoIjj98PGQ+aTyRX3kbc0gQEdp8gF7C2Uz0hNEGVn75ju6HEmNsSn2UWZ/zQslUE1COw0ulQoFnuDK49huI7/QuAtepOaZC74vKQj/yP+Ozu5FTtvX5g5+QSAfyxWf/9c4DybiPvkpr2LPoPRmIRL3l+VFZaiXi2OQQwAgd07lihkbzcnFrCBF3Ar8j8LSfAaPhkRF0878WPZYjc/anrljY8Us6QqQsquJLxe2669xwofB8xP9wOmt6MT7Tu8UWIQSeaFEUDVDUjDPhSfcnc+XvYVYfOI0dmpK6ermll3De3JywnrtOt+eOL2AMFb9icNByF5f+DNOfAGeeKixD4VifZ+yB6/pJdaSOBfNsxsSQ3pLguBPVM/+jo7dMItipaq8eibgfrw/jreHCaaDvWdWtpbD5fK+vcLpEHheETRLxZOv5E8KI4Cbmp5BgdnBgBflWlL4miOhsFDz1vupnHOX3keEaIBpfkH/K2I6RxdLv569/nXOajc2QI8yBQX1vXGQl7sK2ROSZVL5p5Vfc1waOCaV41j63OQthsqGq5Njkw4j4yUyY3TmwcYj02CelFWvbu/rbVzLf/SKBvG8MPXaFPIN2i+jYlWe7sfCze6URm6xPiwFvqUXfUimTl
 5kl03gGA
 22P3WTD3lnWSVEYaaNMTBolUZBcLn6fTs9ugl0pBuamkyMsA6qm82ATvbwh3kdqGkVsIeMc0nnfHamRhNL92Wwqsck+VkE2KszXxdIDpr31l7szgGxaGBEI9TFfQWj3OONZd6O9kNyMEQ+xi12I5B9jq37m+Sdaf3IRn8wehK6VJQwoZwpoHntLelUPsbv7rRS/pNaWHyaFNiC9NTneCBQaR3IennWEzgNu8OKBqlAD8X9X2wBuAXKm57ce9oxfHWVa6MYvH4jiL9KGHS0QG9hfmGE8BU5eqVBL22ZNpdta4LP09WP0ubFau1/1Yc1zDWBbj/JTCzq+G/Z3t3BVYJbr9anCVdPz94V8odY7hmEuhLSBBqlDcWydutIJmlGUWDz3zyuiN26qCVaXIzz7my/rbQFfYflA2/K6hGZ4w8be3dGPiyimlzQaUpUq2WfZsbBP/Q9ZAluF/CJySF79SPvzTB8Nfc83KHY3ZgoW1F9852SX4Sxx5NlPujUUPnmIG2qvL4qOkVWkKFPwNCscAze7yyXUxy16AlQ8tqhb8KV9qKySgQ51S8cjb0Z0XrEaUp0Ww1gJy/ShVx0Jma8xLWTN9icg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 06 Nov 2026 21:57:36 +0100, Konstantin Khorenko wrote:
> load_elf_phdrs() returns NULL on any failure, and load_elf_binary()
> turns that into -ENOEXEC for the executable and -ELIBBAD for its
> interpreter. A failed allocation or read of the program header table
> then looks like a bad file, and glibc's execvp() runs the ELF with
> /bin/sh.
> 
> v2 changes the errno of those two failures and nothing else. Patch 2
> adds a selftest for both what stays and what changes.
> 
> [...]

Applied to the kernel-7.5.misc branch of the vfs/vfs.git tree.
Patches in the kernel-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: kernel-7.5.misc

[1/2] binfmt_elf: return the real error when program headers cannot be loaded
      https://git.kernel.org/vfs/vfs/c/296e9bafaab7
[2/2] selftests/exec: check the errors of an unloadable program header table
      https://git.kernel.org/vfs/vfs/c/00e3f3e675a4



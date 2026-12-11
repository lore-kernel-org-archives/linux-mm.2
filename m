Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D2BC606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQLEwAOB
Received: by kanga.kvack.org (Postfix)
	id 1FB216B06DE; Fri, 11 Dec 2026 06:47:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AB2F6B06DF; Fri, 11 Dec 2026 06:47:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E86E6B06E0; Fri, 11 Dec 2026 06:47:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E73636B06DE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:47:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 638BFC09D3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:47:53 +0000 (UTC)
X-FDA: 85531528026.28.A1D9DA3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id B7CA71C000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:47:51 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQLEwAOB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796989671;
	b=kpokwcWC0qE0+P9Tvq1hMSFANSTYcs33ryOwxJ7JRGTVyS62mOFQ/9noZ0xVm6FmorXLJz
	QFG4nWi0WAGL1BlMPa9tZwrXvCaJiu8ZRpf9xFoJZ8Hxvfhzuxv8PnkAdVxAf3ximB4cno
	pxvDoYP4oYcmWegpLsVxrHEGbp3/yWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s4TFH11knC9hwEyz9oycyRsDMBodxkzAz+ovSMHh/Qg=;
	b=zfFistxpf/b2zAmLEp1ygNbxZ9JXHBFUYMhvjhifzvl/hB1pXZvUfqpns/ROSZ9YclRR42
	2xnnO7agqrTWiE+cz5y5rmnbyJ77BLEF3QpZ7QMJucmOtZzK+rJ05Xq3IJqRYhhf+cKBmj
	PqlAbKJsUDK3azNLr/Khc6gp4D3/O30=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQLEwAOB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DD90B43D40;
	Fri, 11 Dec 2026 11:47:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C8D1F0092B;
	Fri, 11 Dec 2026 11:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989670;
	bh=s4TFH11knC9hwEyz9oycyRsDMBodxkzAz+ovSMHh/Qg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mQLEwAOBDkS9GdEbl0HBHGigmJtQLvTnTYj0QQoWeaktMspwjiNvGqG1UZCvtCA8v
	 WLTtidYrudtKOwdEJHiFSn+hniTEnHF4+JXGSd7n+qKjGaitXX9YokcP3G+NJnV8eL
	 wQr2fGo4z4BfVOIGH7U7Eq5VbyZOAW2RWeoXHJ+0Upa+Y2Y/3QwL+22nkxcOkIfVyw
	 vJ+PwczAIT6YFHIRy27Hhvm6mOgw9K7qu8SZEtoQxfus4PjClGXUIDDwVAs2S0BEoO
	 AsITpYIRoGXzaS5wd+0t2CWqENWcsr4QscJWie4oXnoLie2fqlgr+sdYJrke6xF8fa
	 zVbWZ6ev/8DgQ==
From: Christian Brauner <brauner@kernel.org>
To: oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, 
 Rik van Riel <riel@surriel.com>, amd-gfx@lists.freedesktop.org, 
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
 sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 0/7] bpf, fork: fix
 use-after-frees on task pointers
Message-Id: <20261211-umkleiden-datei-unbrauchbar-254586f81788@brauner>
Date: Fri, 11 Dec 2026 12:47:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b
X-Stat-Signature: jdi6uryqc39rwik9638xsd5y5nsaczt7
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B7CA71C000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796989671-341367
X-HE-Meta: U2FsdGVkX1+O5edO5Ip9ORw5C5vQj6h2Lh+K4g8kpmI5Th5VLmgjMMW0XdzbVuU90UP7AM1YmuCm1UhpkN6uoMhOGiEpoII9M3FO1ZLvhPmZ58Jf+WZ9NATIyNAbpxxfDlcosAomQi3Bc2hT8ayDUnriJalootGPZCf6AmPos5bmMHpO+lWVU1F66LUsA77nT6NeQ3o1F3Z29+ir6A9QV0xRecv5I0V3qJbDFpHJAhc0KZyg7MnkMBZPUepU6bDl8dNA3hotWP8ferxsXTM2c8lSpmBWVJqdSJ3/y6/Ogby5KotrJaUpkDiz7c+0WTur0Rm1AEvN26A6JV3eP8dmIkc/B/6iAaci7b3eQ7rVv71NoQvPfeXRbEDfs2wzxpoLNUv3lGRRenSNvX15VDCuL2QEvE1lP1rUhqts4XoSGK4vJwyRiIs7Bmf5vtGi1Hs6ApWm+R3ie4leDC8et32s9VKdy9uFK2GUk8etpSVhNJapbce3iKL7zarYXxmX+ffZOS/YXgpxpHunuQs1zX86r/r5gbhYqgsFRu7+Pru5OVe8zOJgH5661p+3m1IEvAzz2LIPPRnvRkLiTP7s7ljmeOPELjql15U/7wuANnT0UoRdsgVYXDf/nSecmYMKtGDp5frfrizbcb8hGTkY1kViSEVLpd2cmrt+JfZioDkWzziB/3l0E0tLuMn9twDXAwSeBmg0PMj09+IrhRdtI0XsEYgeXl4pGA7MYQ/lUWi2EZtXuq16XauzMJiAg5iG3Gygj3eQGVLkOHb8cyH1b+u8UKFjGbpwXl2Ju2LiND0Qy2UvyCuR8eC7N7SW+80p86RayLyW/sQtlpjIRsB9BIWXYlVDbw3dmCnpxjhOSti1yTLgm8q8dP1x2E+EL+R1xDWVQgO4HWb2LOBYN4LdNSL9QCCLQykKTiURT9f4oOCuiVEkjb8KWUOVg1bf4MNiKa6NNiQOgtjM2LSUfg7AL6e
 E9MW7GEF
 qJ0wvwyjOYk3dPe80GKyO3DCLxOXYYY7ibKPkANEgUeguvjz8E+WPOsC9LK/TKYnQXTH3iHcvBdy75m+XvpUwNrP2Maqc6gV23hy1vXtSwj8z+2lErZv0m0K+q+wxTxP3/CzJhMDhG71R/mCYuiDACC8oAzC1SKS7OsPlgUaXxe+Kx9FLGNmnVSh7Sg7n2ovG0ajYOqbpLSDEUBP5ib074HPJ+7hI7q8QN9TiXQhRpdhVS+kUrXyr2vDgIKDUxGBF5eCoekf9GHw93mpLEASo4xUvK/Kaju2eOwu6ftB0Z6Ku8YVrowMaUYEOuLuIR5URXTqJbYOVmyVMUZqPRDAnQ8tGxo8gcpaAS5YBfwCQs6tB7S2NNAv4lG3P0OarhErUabJu98tTTwzPV3hvYfOp8dJypu/vExD82SldkFOT38aYboS0UPP3zlFv7StXtTX8HN5K0nQorvU8srU1jqwDcrW9DBkP94azJQ+qdOezkQUWVe5aBwDnNAFZJNjwtVCRwJKDVYVXa7HpK90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:27:49 -0500, Chris Mason wrote:
> This is v4 of the AI generated fixes for stale pointers in task_struct.
> 
> Once a task has been released, its pointers to other tasks can be stale, and so
> can some of them while it's still being forked.  Patches 1-5 fix the kernel code
> that trips over that, and patch 6 gives BPF programs a safe way to get a task's
> parent.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[3/7] tsacct: don't read the leader of a reaped thread
      https://git.kernel.org/vfs/vfs/c/d11eae30ac55



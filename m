Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6EAED606A680
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRpE8QzX
Received: by kanga.kvack.org (Postfix)
	id 975786B06DF; Fri, 11 Dec 2026 06:48:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 926446B06E1; Fri, 11 Dec 2026 06:48:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83C876B06E2; Fri, 11 Dec 2026 06:48:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B7A06B06DF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:48:23 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 05B401409C0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:48:23 +0000 (UTC)
X-FDA: 85531529286.13.3520762
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 56C58C000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:48:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VRpE8QzX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796989701;
	b=ySehAFpjWCQsbC0JVGL2ROcdgVavlS3lXMF1TZtoPOVhSjsTXSv9HE+hcn29rhxPDHkU1o
	yvJfFBgGREJ3i9GqqTkbO0fKVX/bQInQLrfBuSurybzGZDYnV0vyYjr3FQaPVZzPkzsfP6
	PQ8WijwBoDECNwTYp7zxu7FO0WqNvsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8KI3yGX4vjviAJZ1SLzk0xbeDMRvBo8Jp5BvK0nLO0w=;
	b=KahFkjXze/WOFK6bD1fNtTWjvJlYPduaTaupQVCGRKvvYLMMXil2dvJre2HBxKyQLsNu5h
	24XmhKP8PI5lePZQgCZRzeOUNnqhPZUR4+HyTRWpWbRJzC9IDOKaSCEuogVoMcDvB8kNYn
	lpytVEW0PBhjJ6NgPtFGYXvjuXEjBVk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VRpE8QzX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8BF5562770;
	Fri, 11 Dec 2026 11:48:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442321F00A06;
	Fri, 11 Dec 2026 11:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989700;
	bh=8KI3yGX4vjviAJZ1SLzk0xbeDMRvBo8Jp5BvK0nLO0w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VRpE8QzXAy4BvLpZsLOidSNntrxnz3Cs9t9qUVjn5kjJJw3MHtjN2gVjHpa8PLKzY
	 O7SlpJ7NGUhS1NhvKSD8n1PuVmevFMqacm0KLSHOUDTemn0tzJaHWjAhDZcqmvq1IU
	 SO2b5vEU7+CKEEuyUsGiuvxiC9cdCMLcn5e/9qJ1CwrUZ5EOPAO7gipNWvl4Vd5k6R
	 n2+ZNS3HCQb2nyqqayhU9ooGWx4KYWlnXyYie4m6Mg2cPKbk6LqqYmsXHbjjTmK7vy
	 iYtkYiZ90ByuKfG4egECPxQGpauc6vGit+9bWsG/HAN08Ap11Al30QmXbNm7796dn7
	 tyvpFYCMNsmbA==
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
In-Reply-To: <20261208195337.14861-4-mason@kernel.org>
References: <20261208195337.14861-4-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 3/7] tsacct: don't read the leader
 of a reaped thread
Message-Id: <20261211-bandbreite-ingwer-rohrleitung-c6ee8ece554b@brauner>
Date: Fri, 11 Dec 2026 12:48:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b
X-Rspamd-Queue-Id: 56C58C000D
X-Stat-Signature: xqc9psp1jcxuc35itztiy3kaehrj8yye
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796989701-205529
X-HE-Meta: U2FsdGVkX1/FcvnXNQoHRl4HgsYW2lpKzJcp9ye9/AgUjEYISXJ84idPeOmjfN2tw4gzbxFKY7gmYEz9Qp/wYQKrWt6DJ3r9XMZ+FQhNT5FCJ+bpRRT1MXH2uHyHyla9ybFqhAeXy0HFY7yD3RVZvNyENxk9GfSovwmh0A/Ms9fadEK1+Y8F9K9bnSLLPd0kSK/qf9OY09WtEMl48HcHmvFKC2/XQaowSs3jgFizCkmZHDT5yTPbCL3BC/4HQuRXd79U5gvjJTh+FSgbB+uWkP1CAoTwwY2MTgR91Kyv9+Gj7oHMD00nW/LsDftEQrsbd+Z3TDAcOJpnOGzhWRxdPcssR4nYMefipmOQd0lQEK5171dqHFA9LOTZiEHU9ej6/d0wtUgJQuZK+hejBabAqdUY4Nbx4NUht5K3VjqIhjchLmYTl60eU7liTOIXRYS1MgCXVoYuYHoJRgX5a9mGQ2bLYmQ0FYMEWMyXxjLrg9ymTa/D1olW2OSym6TmDzfVcw7UISz3B7j5inD/fA/QwBK/jxW/9h+AQxEWemBxF33pALx7SNi649+D7BwBUDzZ5vJ9Q/xFjd2HLiNSF/IZswWgX42z/LXeVX9PflHdxvRyAkqLw4S8ejeo7exLCXXjbjfCgvIPhnHjxZKVWzU1awmbwn0iaxdsMVAwpxgAMYyBTPfvcJWh6gh9gyeX/xCQtNriPTsv076uI7wVOvhijQR9zYldU3JPS/kB+UQsBQbyZVtmuw47tYNmtrJ+ymiXM0GqkULI3FMYXbrnK7R3cqlgxWdtQTvABjfGZOhfXRNxyt8d4lZK1HV67hsaDMwE8IiI2ddxgknQqJufb7hruStZ/535NstxFapyY8d/PpyZ3dFxbTU3RaJSmcK7zOvtTgSS9JfUH9V/M7JSdhu3RBfL8oxUEz9n7cO4mmiCoTJDIwD36alNL94EeLngxXGU6ukvcSUgXcbT/PgDdmU
 /XeIoZYx
 Y/tmSo6EEM9GbmaF3rSaWnP2ETlhFKMgJRdWc2q1Lwbp63LqNAL0o9KzBRDvX+/im143R6meVJjS/rdXsqnlRApf0iuOtUi9Kp8uvps6tx0eyiAg17qXOaPZnIqhbrPDQWZDYDLIs4bolv1P0qZ8LHzT8LoQ3BkNE+Xgd6wIni/9w8NPJHOh2pDm0ECi4GRYlS649r+lRszkerB6gFv/phJDCk7X5y3YIiBZ/iisajKIJaNu5olW60yXeYKPHHw8guS5nylXmY6sIo8p7p2rbaFEBNSTUa6QIf2pqdBCcgA6mlaOVxM56BuBKCurCC8iZDMbKw86avRGeXUToxEdC7bvutaAGduZ9UHBygxBR4N2/GVMSCBKdzjl/YIWI+iOmqkPA17MZ1Uqjp5fHfz9rIpXbMWNWWC468G4aK63NI6XHLtPTolxApw/52ud/erUxRR9+GslYsDWJA23ZWTLgdQmW2ec0lSNc/ISm4sWToFOv0Ko6fVYZdFZDtTnFTWZq+QeDZDdPvCHqTWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:28:07 -0500, Chris Mason wrote:
> taskstats causes a use-after-free if a process exits while the stats of
> one of its threads are being read.
> 
> bacct_add_tsk() reads the start time of the thread's group leader. But
> taskstats only holds a reference on the thread itself, so the leader can
> be reaped and freed in the meantime.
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



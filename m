Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF6B3606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MYuNQsVo
Received: by kanga.kvack.org (Postfix)
	id B30256B00EF; Tue, 22 Dec 2026 14:01:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE09D6B05B0; Tue, 22 Dec 2026 14:01:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 982546B05B1; Tue, 22 Dec 2026 14:01:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 73EC46B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:01:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D66B81C54C2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:01:24 +0000 (UTC)
X-FDA: 85572537288.23.5AFF583
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7DA68C0020
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:01:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MYuNQsVo;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.69 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797966083;
	b=1pxhrbZhwGnI7n5PWbhr6xdvuZTSeM29P0YD6OUk2MKtlXuQfyQkcPq/21Nl4Kha1a3n1o
	2q3OdzqSlebjRyasP7EhTsBnH0A79gnIiOlHY4gAp6u6BztLaNH8Kl2ALUqY+jkHbwezm4
	mxtu4V9SmV/l54KJgmUjZAaniF/wW5o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797966083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KRcqMdSWNav2rGbtnZIUqalMREIx+Xafr53eGsxN4nc=;
	b=ubgGe8ImQaw4NbTcZV9XfgeQDZjGjwVyytDGMJkHLDOKocc5g8cMSmTOnEQPXCBcx+KSol
	v5USW3nhwzMFRX3HhztbsLHM1axAKuPyBW3UYPoBUcE+svvEx22sKEAwiH9WPCcBp3Tr7r
	7QYD01KNPlzIAEVY4ORviy4f50W8KfU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MYuNQsVo;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.69 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sLwtRCtHAPm+kxlbPOs4Hh8XBRjwcBZGeyrpoLYHtiM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797966080; v=1; x=1798570880;
 b=MYuNQsVom6Bis6RdEt7RHWEvmJ22053P4cOT3xX6JezZC8km5ZCCgNApq9wbt5fmYqwi73bk
 0lxUbpYxOq8h44M+K+DxGziZ//1O595DySswG7RBncxIaX3pvWlE0Y2PKmxSEQnKZ+JkFF11OK6
 cAq87aEi/T3E2pfYOBndpiGM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 130bdae3d0363aec;
	Tue, 22 Dec 2026 19:01:20 +0000
X-Mizu-Trace-ID: 130bdae3d0363aec
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 11:01:19 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Thomas Andersson <thomas.andersson@gmail.com>, 
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayrHA6xJEcxwqcbu@linux.dev>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name>
 <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 7DA68C0020
X-Rspamd-Server: rspam03
X-Stat-Signature: dr9dsgeceu6zawkjswhtbenzoqt8y3to
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797966082-590673
X-HE-Meta: U2FsdGVkX1/V/VMV8mg4umSCUAT+QcXXGWhB/nNR4zSZO5i6dCc9SICFZdh3hOYbDVC6v8fcZ3daHv+CP6oH8458HJeLz/wLEEb1YmKq//Rz9y6mPp3EaKrNmHsudhv9Y4Euaskgg38+eLMV7Ddr4MBhOV9dIz3d97P3iIAoth6njQAu3o0H+Gk7cjbYoByUZZOryfzqQytFkY4iqbK7DXlZCgF1AJNsf0ka3bB3+FbyfPCkBPrImDr/FgeOQEc/Vq69HfktgbUapOpamP43MumHbyYR3iyfkr2q5HNsakT2QNrskWaPMA2UWG732tcS1OK+tGsqPNZMUG8eeFFulz5B6SMQ22/QcZYAnX4mGe1K5ZuIdpR3iIWrf22jHX8O/olJXqMzIS/wVUhls/2O6dNKwwSodZIroR1PxnD4qixU4s2jDSx8Q0YcLtQgWB3VHuc3xsBPLe9z1vsNx9MsE+713Rj1hFhdPgNxrUWeiVYS69QEABXI4QtYOYO5guWC5BFGYYoDTXTpacaJwbM9bqhwkhH/xuMclU+ab9RKNYdsfxwIHHdtzCwVPVj62sIurDq5ECmVydhOSqaTtM1zRQ+mOYJScJ0ExAjBaskCiweeqU4actGuQBx2R7grhRMSpmkVw4aqMe957FrkX5ncgHeViuiXrEiqRQ0rOc1mgLmS/rHqG9HIIQZV4l1IeNIilrLBsgfxh1ELLk3OD4liW1yh7UeI4ZqwWKYdN07CfR8OYCy12dlcZLWgmMdvCRVrQFN69eDmbefK69tLZKHdX4uDnNzGS8L+nq/tI5R0FCPP+B5xMdzJ+QRYH/gb4lOcDQ3FDcJf3dYk4aqNkjdxrXaNEp+LTUQf8iobAJLBHoMQ5ZSroIhXicpU6uVJ1zrj+9tBvDkS/aTDfXfPCg9INX98cpEML0PJIYczhnhMOJZL6lZHRd3arZLlRplZzmYmD2DPN7hqHe1avrrrALY
 iCYvltht
 9VexY6jLmToqr/W3OcWoYRAl4LcGmwwyudpIvnXOZjhNCDHZeLrgv2hIk2pbhbjASkDSPFtpALZssYK9j4BH3a/36y3GmhMwjkv3esSftczFFQ6nC0TtDtGSjBAH006wZ81FU5TL2lfYw0je9CDNwN6BAKwOXtJ+3of9RcuK2ZT+cM6XncXtkAhVKT/W06OOmc6hacyY0gLCW7/vxT9BJ8ViO5cVr+Y6M5rNZXXpSJgTMuN8Vkib5tnzGGEQaOmNAZQb2CtLH8hmPDA08GI1zpBsy/se+/MBLVF72fnig0v3FW9bKsGwGn0yH+qbBYKJJTRRc/VZUG7zi2c8WnAGxcqv2laht2e/eWRumBhRn5MNle1F3rTYtbO8WUvQnc2w4zt+7AUMfqQ+vM/HMJNjvl2tWmqjxNQ9S6fmtM5iFdQHx2j788oIV0LiHYMk8u1xLIIQkhQ/v9bvi3w72CfT1JGYBPID//qwbn3uBMFe6rUdQTnkLs9fvcQ7SHPv5DPknSMeTfxKIHxwQqHVuquqEuFfFDzTf9tAHpz8qcVILsTbWsMKoPNu6X5oWZfYTjfTpX4QT+rZ5V8sqBCrkDotOR1I98QLzu7vLFX1y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 06:25:25PM +0800, Barry Song wrote:
[...]
> Hi Chris,
> 
> We've seen complaints about classic LRU on Android with the per-PID
> memcg model, where a single phone can have around 1,000 memcgs.
> To ensure fairness, a full walk continues scanning all memcgs even
> after the reclaim target has been met, which has been a significant
> source of long reclaim latencies.
> 
> We'd therefore prefer not to reintroduce into MGLRU the very latency
> issues we've been trying to move away from with classic LRU.
> 

Just to be clear, this "preference" does not matter in the face of a broken
user-visible feature, i.e. memory.low. So, let's continue to work on a mutually
agreeable solution, but ultimately, fixing memory.low takes precedence over a
possible regression.



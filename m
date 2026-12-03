Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3197606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgYLGGHF
Received: by kanga.kvack.org (Postfix)
	id 731CC6B05B6; Wed,  2 Dec 2026 20:39:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E1FC6B05B7; Wed,  2 Dec 2026 20:39:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F77C6B05B8; Wed,  2 Dec 2026 20:39:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 336876B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:39:56 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A2D2016053B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:39:55 +0000 (UTC)
X-FDA: 85500965550.08.C9A569F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 10E70C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:39:53 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PgYLGGHF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261994;
	b=2iTW8gQSUgs0Fp+t1ToQihKEdC6bJFzGjGGGLKA911ipu9FkVpd/5+oz6C+kqE++9wuFUz
	DLiV7u6VCaAQ99YLYLcslEiH+gIUa3kHAst+3Ut5GI+rsseatQ8D5g4Txxfqo+PPQKDkxI
	9TgfaIFRuVqgdgTlmCe+D5S0Lmx37TI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rql+MRkLj6JR2XCnzu0eh2BvgeMG5GiMcFy8HdBWxFE=;
	b=q7F95BHoi8MO19JQO/0peiMs4r0TrN59EY1v+1O4wojlGQyPidcycz1kJhtyjP/ED5iqNK
	1VBUixG6HjIJRoFa3aJzYV1IOwhYVYM7pne/BgGhiNjVwMBtZvXrE5HaFHBaeGJ200QCMO
	3AewYeOGgwEkT9XGtTNNLza3n2/zsHA=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PgYLGGHF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0A386061D;
	Thu,  3 Dec 2026 01:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE8D1F000C1;
	Thu,  3 Dec 2026 01:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261992;
	bh=rql+MRkLj6JR2XCnzu0eh2BvgeMG5GiMcFy8HdBWxFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PgYLGGHFcxhYr2q4QZ64YdpuWYNXI+yuk53E+xyh7Ramy+M3I/TsopiFOkwxFInLp
	 EnISQD01tS4WIxrREgMUUMU34T9athwKjNgmvQJoJyzE1LQN6l66KVfa962ApcyjoC
	 HoK5F6MLBVNVFDf0NfZ4B2EFwXModRDGQSa6g9F8bkWidETg2ynYlUT4nB2s2Ak0c+
	 OVqdeUIg0/z7WjEKBbzCuD53KBUJJA6VSdx/HLAacmBXh7xGdM8ObAelKybhKUZR+F
	 ny2/o5ixoOkkCpwXDDlg571rEhCtXGsRBELcjo+9brywbhD29FBvbzT7/T+ZjMZNt3
	 ueheBrGaNDE1A==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Wed,  2 Dec 2026 17:39:44 -0800
Message-ID: <20261203013945.1143848-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179623279152.18.12629425945716322074.b4-reply@b4>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 10E70C0008
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 5dk3jq13hhe474irame8bn3rreno1uyj
X-HE-Tag: 1796261993-354354
X-HE-Meta: U2FsdGVkX1/bnOMZa+Tz3pbRaNiZ8FcdvLNkQ2eu2UnqTLW6FPZO3NMZ5NoDGEqjZFEKaJaOdDj8EvAQoJr+0yB4k1N6q5IN4S8dmYeP7MfCPAeolQcwYwWB6JEFisn2ue+Gf/LR8SRIED1edYTk/U3E6KZVwJy29KnGCfwfsLOvsj8zNPtLv8zPSsBuyfiNt8A7TWu3K+ZLVsakVv1vyNLjiWEav1k4k33Yer+0nB2ke9ylB74Ilwp6MEU3iH4po/8HWjuo3l4PJnSXRaRSByaLHd0vgaDwt3jc4gZIkTnasqb9mtnV9GxNv6rah8NnEj/x+gnqMKFgWxllcpTtSREyYeq31PeGocxPuD2nG8HOV3E6QJjdAUwN++Dq+1PYwJq6lII00FsYBlCDmaCUop68v78/L3n1XM3Xw4U61AXaZiBBKYe6g1SZ+oqmpfEem4Tr9CjL7t/dXSW3POcRxvDkLUvxxJp5GevYPlrSdVkvHgglJBGG/16sk811yjh+HpD0HAdbwlccQ7JJ58YQpu20ygBhaoOtTAdGz41uIRAUVzLaUCkXi0QI33Dzk8Cc8FSsi8bXbGrONTRMvc0615zC8SKBeL4Ovt5ikNO79B71axnnP8U2Ra6s8QD5i32FfB47UvCR+codvLQvMMZu7IMNkKsnSFhzkfhVzVCYs/9rl2ek8+1xa2I7cyP8v+QP8/qNq5LE1Pt43vkFtAzFHmmqKItJSWh6FohWTxLAhMf0BEFcFnyayg3aW0VEcG84AcFHrHYlemRaeytnRxP98ryyO+/2ve0u+bkOUY0r7q85uQcH1JGOCh1PcFryvVXNEpEhqGIKEs65+sHo4rRODoThtusC7YnW9cM59ESanipU6ewo1AoflGYykLqtftE0wUyNm8w8S4/QnL/aFHcCe1h0D5tBhd/EdT8O96H7NIVTW0Yny9LKq/6mD7Z+F1TXsasofq1kTxcQ/s+o99i
 zPgF7jbK
 oZ0em8+kbUZE1LXwEsJbn3kntLKfiYiauThTHecJKEb5Ment15EGwyeUzjrWNu1PfSxERptbJQkP1LmrMegouT86zWMVvd5wHv6JwWb0KttDXnrLPLYwvQPM73aUULPjBxVNfz2Dhq10/SZ7PwYCD0K+21N2cgqUOJJj+aZz0ZsrExvOJBdJz9n3Ae803wZM7FzuY4TvhvIYQ9bxM3teIEWonSTbZ32C1ip5X1l+6zBnovYm8h3dAOLHfDEZYy5wjWNpCT/ZCt/oRBvavIgd5EvPWNVI8cYSRh+SDGRcGIMNMB/a5WCPKhs5ctWxWFpVlr9NDWOZMbTdVpQj43XyI4KoAhR8Cei4a8cIC9Y6rycku3TcPHd+GzZDjz60JNEFiajRfiKL35XPP/YBAgJAh1rOURiaK0Wz1ITLOsooYvv9pNebvEkCQVi+5iqY9l3aH7W4xZ/ReShgRZ9Lm5ck1EbsUKOOd8Nm3N82gStK5wtwtXkabgZUElhhzI3BBABDdFSPg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 04:33:11 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> 
> On Tue, 01 Dec 2026 18:28:31 -0800 SJ Park wrote:
> 
> > +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
> 
> The remainder times 100 in mult_frac() is still computed in 32 bits,
> so it can overflow.

You're right.  But it is hard to imagine if this will be a common and real
problem.  Do you have specific use case that this can be a real problem?


Thanks,
SJ

[...]


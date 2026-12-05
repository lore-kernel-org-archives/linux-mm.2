Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24A44606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eii4CzWo
Received: by kanga.kvack.org (Postfix)
	id 3C52B6B05C9; Fri,  4 Dec 2026 20:31:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3516D6B05CA; Fri,  4 Dec 2026 20:31:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23E3D6B05CB; Fri,  4 Dec 2026 20:31:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0246A6B05C9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:31:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7EBBD16057E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:31:09 +0000 (UTC)
X-FDA: 85508201058.18.AE8DC5A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id F33C02000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:31:07 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eii4CzWo;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796434268;
	b=fQ+2B5EZZg28LsUDjOeOH8sxMF8pABjwuMqyNhL0iGar+XwUdX8qZ/4r5/fLLq2abzXVAC
	KWy9trE/ZYIy93lz0mPdO/ZSdySGIX50axDYhiuXIsZ13HstCrlB5a2n11sVVYBJTeVLJ7
	FQjQdugXz/idYWw8uMNflox1ZOfPAeg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796434268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=YE7yfDD1ywz/ohPRCOd0w+77r3GSlxAi+LCQ14uM0H4=;
	b=CHIsGM4byM4fRI0O8M/Pn39MB1pZVPAXG3aCd70KMyHF9uECs/Dl7OWmKtdG37lVLDbRu+
	KdJnbuupkYOPcvAXuxBjUVMd02n2OVYEvylSZKsYiBn/masAUPxwqbhNv1ChO7xsrivbcq
	0IiPTdEtWZkXB/n8cTujd1HlhmFmPSU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eii4CzWo;
	spf=pass (imf13.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55AB744222
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:31:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227AC1F00A06;
	Sat,  5 Dec 2026 01:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796434266;
	bh=YE7yfDD1ywz/ohPRCOd0w+77r3GSlxAi+LCQ14uM0H4=;
	h=From:To:Cc:Subject:Date;
	b=Eii4CzWo9rBIWG7nQ3fgkw21tNUOA3cyfnCnuXtHJYIOzuG7l+zuNZIANHkLgFgli
	 AX21DwdMENko7W+X177LH6lQav2khYSV46+opTP2hy28vUcztYB510pmk5WyzWB4mL
	 wqHTLde4fFhRk1VZeLGCTj4AJW2Lx0SeukofexDugKK7Aikt4seoRlmDzX+OgiV469
	 pWzKJ8qTZPI96k56zN0aPEbRpIVJlTYaMmCU6vcdVWHhrie+4MnbI0BkysJNXdi+Hw
	 30sKYeJb52zRxLLFnRU9FOqbbvR5a119Q0dKzmX+KdPDM9tpm1zXmwcGc+RQou3lO0
	 aX+Ph7YhG8xFg==
From: SJ Park <sj@kernel.org>
To: damon@lists.linux.dev
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org
Subject: DAMON patches cutoff for 7.5-rc1
Date: Fri,  4 Dec 2026 17:30:58 -0800
Message-ID: <20261205013059.95733-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9ad97pq191gpx1kxpwzmkupqg9a3oxt7
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F33C02000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796434267-810751
X-HE-Meta: U2FsdGVkX18EOjPORaLtyffOAR+LILyae4T+JV3cea3D0fKL22x74hm0vfnPoCYZukMvc1fr0gxt57FKShY9PIOI1BZbOKntFbSEfZHtsKzZq7DJMhh+vfRQb+pOvbMGgH5cEPnTAIwSHvYm8yXlnW4jLUGDb0yRZDbgos9eVj38m6PviJ2dHDvYiNkKp6W3+65mGh2tlNNsEAqcZgwgEodOLagS28gtWaenolwDlEiw1RheCh98RKh1E9PmEjAmFnWwuEkec9QfAc9reYfOvHrrB7FealwRa7nZxkbJYCQYGZNrvc1XW9pGvy3hqUrSHjwEtjaVIvxu4+sepDNo53IpzpBOkhhrbUm3rzAqP+u7cMzzdQZjhoofPfumwVOVmi9ZgP/r/eGVQKK/au2LaSWHKxSBfh1qNwiHcrLq45ufbB27Mbg71D2EoUqNusziBiXCOWCprYobfJfSS1CakFfA+5NNN7jgiURh2Wr7fM5RRfBFsHi2ZKa6N5oSB8IJmTQ3p6d0+42ZIicbVt9oTY0LKNPbSlVYsJtFJJF5H4o/4vgZUdhb8wXFbCuqYz0OWdiNaM5h5O5s5V3OikIOZQFrm8RH60IT2H67rygIjF+UpCqbEy1Z+84s500JDirX4tNsUj9r4gNJXSiT7gK79M0Pdj6w8+nG88X0AY5YKUkvt22uw7TxzZYYPdDNY0GfYubzExIfNPB0pnwhZErY3XPZJuHh64H1uYFHOVlbuppvbg+5Mfps3Y1Ne5GsyKpb8p1y5QUNFW/fExGbHWT2tX2N0UFyPqEf7J4uMOQb8fnLzXXrLnj2kgPBovKOubojbGaB5BCJXIDBnsRh7R/Hx8tWJSUEoJPxxgPvNgORxifVxi5aQmrMPsWq5ekh8nTzljjQdhV4d6jp9IunLHyN12dLiTY0zLGgi/sKE9JU7AB7w2iTIwcQG1tX1XfcXv4GvQXDdId16nG2GSSyo3p
 5eBN+fTM
 +WDayjCgdvRka+qT0/iOcuFSIcM1s+0hdDhMuipFGUcJCuvAfVYI98JXYOzpVeMFtPFjvttdVfkrQEX+CAVFlfccdXvV0pw6IDHTBgPE257lCKwNkxZmabGRRB6hV4T81+2jnv+uZnyNJUjmp3FdpQlIF7KPQg+1/YD1tkB6qDhGDFpChVK1qtQTPZtIFOaljYP83bV0fSrsPUhz1uFB2aTvI9+eqolf5QQFWMWLTxdqkY2OCin7tKrl1XuYcSDp8QRyIPJekOokKREyj/k0zP3rvUUT2WNii335//nEiGS5qsEHVLJGqQoQe58S2ScG1aFq01ndy3EQq04cf0vSQrvmwfO3ZlpS5TDNn1GhLwoujTVTZJx3G+cXW4zf56UQkG/EZT2Kiqus/vl7OPsba+gcxZRvu246Bx8kOdl8o/+ZSRS7lOuxsW0b1+rfDcM0az59YY7ynt3aoX/V1B4/sfYq/nFTlf8I49NwmNkPhqd0ywPIEK+ndSnjZyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello community,


We will have 7.4-rc6 this Sunday.  To help smooth works on 7.5-rc1 pull
requests, I will pause mm.git merge request purpose patches reposting for
unurgent changes, from the Sunday afternoon to 7.5-rc1 release.  That for
urgent fixes will not be paused.

No action from patch submitters is needed.  I will keep reviewing all patches.
If the patch looks good enough to be eventually be landed on the mainline, I
will keep adding those into damon/next tree.  So, please keep posting any
unurgent patch at any time.


Thanks,
SJ


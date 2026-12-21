Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8150606A339
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcCCjN4v
Received: by kanga.kvack.org (Postfix)
	id 0F0496B05B3; Mon, 21 Dec 2026 16:51:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A0E36B05B6; Mon, 21 Dec 2026 16:51:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA9F36B05B7; Mon, 21 Dec 2026 16:51:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C1A506B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:51:26 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 468AA1A168D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:26 +0000 (UTC)
X-FDA: 85569336972.11.708EB16
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 941354000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:24 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CcCCjN4v;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797889884;
	b=CJx6z8U2hRopR81ZtFX3/NacFAixSpddCco7BU10iep3Hcl+g6mC75EuOb3BPkaJQ0j3Sr
	p7JaSo/aOU3Jt2sZdiT5HyA6HXVGonwiCkr93Zm7eiL8PNjEPqcDuLnX6whV+32T4EnUqH
	ms0XBm1ug2EPQmqxFm0+6OagIcLWikM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797889884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7xb6CrOkNIQcbLEQnudW03YBAwLFTvb2Q0ztWQTziWg=;
	b=h7bAnO/VYh8lHvnE2U2N4Ode0W8dVtDjrrZsBxg6UrU3GVGZs6MCSAzba95y+92gVTTgsa
	Fra3rp7oDJeeYdWljnHBovzXrmbaDuubvbtOZdRF8VUDYS65XkNupgqRUzdFtNpWoLYv7z
	/crauM1rjzmu3VTXEF1fkTNSYRKCEkg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CcCCjN4v;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E74060E4B;
	Mon, 21 Dec 2026 21:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C739B1F000DD;
	Mon, 21 Dec 2026 21:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889883;
	bh=7xb6CrOkNIQcbLEQnudW03YBAwLFTvb2Q0ztWQTziWg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CcCCjN4vb84clQfnhp2+YGxzBJoOJ8IDJbT+nsZDvkCYuMhhlwkb/OdjOgMKsq4PY
	 dgiTkAzEXifcpkVhr36UqRM/RaFRGPE+LSu+5SFz1Z+eZVcFGMuJ25mNWHTbMAV7ol
	 SlITOOlKTc171/ggKkCvS0k1h23mBnpW0DuhaHib7513DSMNO9EZDTlJgY2kVLguHe
	 ClX3PJc7J+74UDio5kyU3eRC5KpWuSknr7V28Z4Sne0c0eZTpwgRicUN91cPqxHChf
	 4eCKrG0LXGLJJYAGMBPzGHk/PzdfP5/puVdpf7vBGN3aTNcMIyeSH4EXJORjAxzMIq
	 Cv6QoGuNUAhjw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be
 added while preserved
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261219104039.40070-3-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-3-longwei27@huawei.com>
Date: Mon, 21 Dec 2026 16:51:18 -0500
Message-Id: <179788987842.2593083.8933576121192547386.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=716; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=cyl6o4einkDLUzOmtIg7we+SZU68WdWFG8s4t097Lrk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZ9YGJ/Z0TLZGfKKThoS5GL+QWevyBUq3gSJl
 /WL0KZTKKSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymfWAAKCRC7dyhM23N6
 3nPVEACKmtW5OiEwHY4LDLwjhUJnGtjScjLZ6WZgmOZPeeAWeeQPzysO1n2LUr5Ive0L8iknkfi
 ehQlp2oZ4PkEhEwfZBt3coL99nJwziAvIYJJsIKsp+QSulQ0jgwhR347NipfMZtKa11M9tmc0m2
 mcr0dKXIxjx3fa2eAvMfs5wq3hj/gFoRKLP6jO3Elre4DVeoaMQqro4pUt3Ou61HQuHNVL/Xvq/
 9qNFrntMXB2rEkoA5tFbTF15Dp8U/JX7CJ6HeTQrTd5QVD19ObxKn5Xuy6iZH9uknAsWoJbtURg
 u81UbdgD+WZdZ0K8vC1RA7SHlQdm/zVguv4EySZE0Wox2xZJke/WCrWMbLH4ffSrSMtnpsttvgK
 00p//CNpr+7x056o1mfvJSLHanpE1ABkJ7iz1k5tuCCAQBlBXNLaVpjGYeakyeCl5+zosELDFtE
 KGbxkahTUYPL9FAXPHgH/S7Dw/Kb3zaqXvgbXMR/0bE/rVZ7cOTHjFMNDDz6+reptxDb7VscD8u
 iYYQpkHuTKeV3LpFNXRWmwVMjxkOyQORqZ0ZrSO/I3Nv3rYSdsLmQF1peDHDOtMQNt8zoUjTPPD
 CHGnpotMtODuJQ0OzaQg7wgrA37JU27EjAGhyBf7oQc8+Ar6pnhHphYV/mCU6KaXg4GSiWJTUNv
 H0xSJHHS2W0kTVA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 941354000F
X-Stat-Signature: 35w6hi3u1yc7bhj9oftic9sefs9proqb
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797889884-31079
X-HE-Meta: U2FsdGVkX19egY1mkIJ3l45idOPghHPqt83/ocQcckyC2QoNQgYxlPegN5LMW1j4MgwjfdENadpcM9mf+/P+R8ZPrFFprXXUlGq4NlRBM15aTRoDGV/eeFCQLo9iIA3ZigNWZ80bZv37BS+c+Y/LVSGxgmyEtYDRw108x2fxp/o1hKycLQdw1yiz3jktBfXOspDFUqYoQVVAMYmOzbHDTHRK9eEW8qFKFmhoUpPr2B9CQd3vb+hLiUCgFl0aXfbeOvDuJjL6axAhlkRmL3tnXtkl1wdsBYNUlfUOMFLwAE+Jshgsn03M+wsDitsPAQbZCH5JT2/lo5R6Jo7H9rgURhPz0JkXFBkOheUVQba7M/98BkD03TqKN1Q3i54z6QQ7SJpug711XlhPjK02bSCSFzhcPU8TJ/rzJraqhY4Rpv64CUrY16/8PaGQOj45wzwofX9VudwdUj3AbeL4XnBx++aKeIRY1oqr7NbXY4TSjC5lWrPQLWhnMg6L0exUYFjMMTkZH76xaAsxF0UP8p6N45OK+rd1R0uuBkliShN4iuggPpfIDeNlhDY3NpmkSFvHMzUZ31CUflWHqYIbJDEd8m/d8FsClBldeF2kihkOSkoMiXl22NHNI3YUKfrNmu+UeNSealR/4H2J+nB4hnNMo/jl1NKfFMrAE0HUxGpHG3ppY+uCXV+ZxP7wc6Hd1rc6jVtmdYKL6QAsYUepQypx3ZFG34GqnEKIpUdG5gqjz9GDHmEppFeI9LpDgX8p1vcH/zQAnuJASNyEdE21yhDHaiIc77Cd/4RNxM4+1DeUgf777Xj4FAUA5uBzjK6ho7tExl3PvEv7vpyufUwkCy3mGiTgOgYV91gb6Ki6xk+YxEN4uovxdtJ64yVYNgSKVgtunPkDZex1n8FkHhwC6N3avO8uLeALn8VezF73U7lt8Nk9RA5gcAA719ruHKbgrZGXYCEW8DfpyNWPU/Z4a7H
 TCzcME1w
 VGf/h4FdbYQQ61TrhYotGi60h1JRlnDEY1QUR3L2exKJyy7nUIpxM+lG9O6hr7/tZV1yY2gsxfQZquT6+ehnEJc35BVkYaklluzaobGA5WNlszDiXQTheBd/iy29/oYGQoyLuUZdzlttd9Xue0fPEb2hfO8hS9DGRuhR7+5uKJZYZ1SMev52rd+KcMRbwLeRNO6KTtXCsCWgI//5zix6blIAPGp0yBpDFlp5Jvc7CKc5w168HN6nHV2fqRlLFpL7ify7ZtjQ3OmC2K4EUeG00Pic6aBHap0zksxfSf8BsQZW4bWU0XMBnd5moligSaDPEaD1ReXyHXgU1tGh3Hw3iGT6hVGdPKbORL7/euEIkSzZWOZf7QAH+gbuJyg73kWP6SbVsyZavfbrT8yw6w3Rc7Ni6afJgJB+TmgGZ7ZaQNMLTDeEdkrzFW17+JoDLoU8hBP3OMsF2xgkp1Ip+82jS+ezJ0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a non-kexec case to liveupdate.c.  While a memfd is preserved,

Drop the first sentence, it isn't needed in the commit message.

> adding a new seal must fail with -EBUSY; re-adding a seal it
> already has must succeed as a no-op; adding any seal to a memfd
> that already has F_SEAL_SEAL must fail with -EPERM, which takes
> precedence over the frozen state.  Sealing must work again after
> the session is closed and the memfd unpreserved.
> 
> The test creates its own memfd with MFD_ALLOW_SEALING instead of
> using the create_and_preserve_memfd() helper, which creates the
> memfd without it and thus unsealable.

Otherwise:
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha



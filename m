Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABC3C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTNO5Wi8
Received: by kanga.kvack.org (Postfix)
	id CEF936B092A; Thu, 10 Dec 2026 13:40:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9F9E6B092C; Thu, 10 Dec 2026 13:40:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8F346B092D; Thu, 10 Dec 2026 13:40:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 965476B092A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:40:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 34467A0833
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:40:53 +0000 (UTC)
X-FDA: 85528939986.08.8FA1615
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 89C30100010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:40:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTNO5Wi8;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796928051;
	b=I/GbUX0IlffGEyxB3b+hmZqvW4SPj7vBDrykoUthOqVBk1VMZUWdLIH2lmivtABMr3moaI
	vinDJ9eXLArljeTXewFoVxPU+Jf/0DblBrI4gw3nFqVFPkMYPHFO6XrsGkG4muhWknf8/8
	cN8UW20P3u515H26FZnR5oOaSLChyWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796928051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XJ6+WcRISqOvHsYzUtWmYoU9YF2cBki8S5fiL7bOHrU=;
	b=nMTgg+HSN5HZAHdjvHf7bPB4i6/AJTbdPoHTuz2LNImL8Z3UWIhTQMYyrHPPD003KpIg8P
	uuHl/wfUcHjgIOkvAfUIVgvlwetlfs5+knrtEyIkwGM6qMBqLd1hmtSUzDhcNPGkRm0lUb
	SfSbC5LaLN1H/U+9sg9uzu+M/Ymiubw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTNO5Wi8;
	spf=pass (imf14.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFDCD401EA;
	Thu, 10 Dec 2026 18:40:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2F51F00A18;
	Thu, 10 Dec 2026 18:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928050;
	bh=XJ6+WcRISqOvHsYzUtWmYoU9YF2cBki8S5fiL7bOHrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTNO5Wi8UEWjrPcYxLbFFOcLTbOdaLq5gzQpe5cNH4Fr+qwW3F2QT6zqkEedRhcWz
	 f+6nBKJG1r8yf3oDXmymp2U/km53RmS9DjwDq/T1V3owHYaM4jNKQxVMdcFUTf51J2
	 n9mJAJmrt/0PnkhRrRLhyaslG+NJG240Zo0cYvPrivbRqvW0RIpCxe829kNA4ejOiJ
	 P0JqqbidlKY47G9iF9GANhJTVPjIHqvxGb+v2URxqdv6gvE+HSszKHP79QERsOsbHw
	 Xyo48he5xbQfOJXnssoTVRWzP91wKik00OjlIhxtlf84/w6brmlf8dCoA4JjV9dHid
	 Lpu7i9irDqg4g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Arnd Bergmann <arnd@arndb.de>,
	Michael Kelley <mhkelley58@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Radek=20Marci=C5=88a?= <github.unusual340@8alias.com>
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on x86-32 PAE
Date: Thu, 10 Dec 2026 13:40:34 -0500
Message-ID: <2026-12-10-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179685226611.7.829265824136840032.1847888462@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 89C30100010
X-Rspam-User:
X-Stat-Signature: amir8118orkxgoeyt8r1u6xdfq5hcd8n
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796928051-535864
X-HE-Meta: U2FsdGVkX1+Lh9CP9Mi/Ota4guTg7B9XaNcg5rUfdYYkwYV/SuHAgfq+r718u0xqSYqDPg8wDqfgG1IguM0a6h1BGqoZFC2jfiQujJtlzGBnnqFibxy/7lG/Symu3xI21zGCUMX8X6Bs3O7xaLX/pEzbweUJH+OqlL+zxGNWfWUb/m/7b6eiieDjY6fPcMRd6n/mE4HpYViL14hUduOKmtmeayRVRtOYgFaIJAGY7ITtur7oHjOmwIAyRedpmmXqlZjkohSLuEDbsIKQ4KMb+/91q7KeUCleQKtFa9w3gkZ6X4JM0MAs6/1vDQg9zA1tHGpDZnO6Cg0iTuxwAujdLNEpO1AgzhbRPvb07vLr3l5z94Ax7j1v2AFvK6NCleZYrf5pNn9tbyWiiJceL0AIUVRidJtDmf9mJ3Ux24hVHfeyA4PWZIeTU9CQ93kBCFZMxLHenE6gYkG2zW3GtjOXlC7AV8My8rvhgyn4XBl68/ak0B7jLTblufYbhzbYT9GafZ4mhLllLlf1aJIYr5ao1X6aoE5bIKIrIOC2Y4PR1YZo9bxBXBBQ4dR14GY6fTss5IpG21lJJhS3WhnmWAb9LZbNMbArwdCp8wOMZeRSH3AqzBhz7GafEq9RGM6kac/VEXRDjvQ8buxm3uWKE7MQ3cYkvaOmJsKLaprwOXgfmLW2LIc8G3Z6RexhPm2Sa+yQXQvw1t7K4dzw34au0KciAlQSzJAlLPp5aVzO9D+jLVhdKg6Y6SbLywa7tRt0GBZfrwyfiX5vtGZ7i0QG1rdnDT+Di5YEd02U3BUJSoddffCjIIYkx330XccSP5jDSMFNujIlutxt6h9N5XLw3BujsxBLhWmp3FNXEl778JFxZ9IHvjImEEG/1CR4E7cJlK9wWYl+jIVhmErSifa8srDtLjthn9+ZM6eu9RdzOFWeduwjWv0veIdEd4uI/NziKoSwfcN6N32iamTW9VYd5zu
 ku9GAWxR
 8QkMHxKG+P+goQVb82Bx8x/DTEIPAuhbwAxStvSOlzKC7TI73UqMPeSBZogksgPxOxbuLZw3L/kbjPB4PIY+kezgVOURPIU6lybKwZnlK4dgO+bzI0usfdbFSlTZxJozhZaeaCYxFc1fuXEZuqR2LOCHLMwH3Mflek7rW+1/YTvTY8KkS8t9Dn9iYWT9vzSqiscTBrjBRKDMj3hacQEhy0KNiT4YtkZjRKTuBMzLG6atbheO+dl4jIH1xbjaKrn3iXQWVrAZVaXNOUPzTDhmt37lfKRiHSfuHTBUueUfGdM1FrBk2C7zyQuw0r7pVrCnqTTTrtxaJmrkVnWk+FgV7YnJic+A+a2IGOqIa75U0hWuvzvnllS3GjHEOMZh1EO8NhEMUszCY9Rz9si2VODmx5M7ILWGLy/9zAepNmv+aHv69c5bOFnBOgQ+8aosagoDLEJj8SQ+rO40k1NAC7+4/6hCqy8JvF2KnYT7N9v8I5JnZRUkUzLr3ykFPjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Both patches are stable-only.

> To preempt DCO concerns, this really is my public GitHub identity.

Two things are needed before these can go in. As a stable-only change,
the series needs an Acked-by from an x86/mm maintainer. And the
Signed-off-by has to be under an address that isn't a forwarding alias:
Greg declined v1 over the @8alias.com sign-off, and this resend carries
the same one.

-- 
Thanks,
Sasha


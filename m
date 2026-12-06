Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51CF4606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGwG+iFP
Received: by kanga.kvack.org (Postfix)
	id 5CACA6B05BE; Sun,  6 Dec 2026 13:23:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57C4E6B05BF; Sun,  6 Dec 2026 13:23:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 46B376B05C0; Sun,  6 Dec 2026 13:23:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2DAD56B05BE
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:23:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BF8B4A81E3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:23:48 +0000 (UTC)
X-FDA: 85514381736.15.C2C6DDF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 316FA160006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:23:47 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hGwG+iFP;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796581427;
	b=pwGB5RpfNqf+l3yIjAmb1EofNFSYq3G7gbljLhmavW/oM+MgiGQqLi2kCrmG0LvaJ0wiiy
	ojFJ5FFOy/mjviDcXCkUCMZF2lzXeg2Y4JAWkOrvVWPDtgclyaDTg+rUpTR3hqFYRnClkM
	lKbpHR32aqL5b3kg6+XaI6KT0vFyENs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796581427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wBMHT0qhiotppKVdUCTe36ElH2/KZCpICnrlNoSN9l0=;
	b=Ds/C457Jah+q/nvnWqyzUSjIRXVWPsq2VvR/AfEIBNy6dIPSdVTBzWKNieRQyX4lfJZC5Z
	yQa23Sf5zOAuKgkNiLT9StrqbR9C0X8seawACGOVaXqG6+NMaRyc0UAcpyxibKB9KLTWDL
	oHAckPB9LNICOn+qJSPgsQZ8Ch54GKU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hGwG+iFP;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B48760D0E;
	Sun,  6 Dec 2026 18:23:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0BB1F0093B;
	Sun,  6 Dec 2026 18:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581426;
	bh=wBMHT0qhiotppKVdUCTe36ElH2/KZCpICnrlNoSN9l0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hGwG+iFP6VCAy0n+vdb1G3NqY2Ip2NAk+zJhp9grOWRbCvvouHBDXoyE3V7u+MbLV
	 XrFHfAqaeRTV40tCUCq5gNBgvgSsxr/C1q8mnc9/cu/CNkTtedVXoAN7IxwWAYeIP3
	 yAxiQHLThWJjSy5KGgLbrCpb3EoJqZ0exlUDORV6+FV7hqCyx9hfQ1MtIb//i3eJTh
	 Djv+Hpg8zwZXzQuV8ZLnUFDe0sPSImN0QFazMLqVEwiJxtU7NXoT0AGWbaYluWnn1b
	 fw/Cdv+xqiINpfW/IoSYxZEpkQEkxMVGnISJnuIPmU6DMRuFhEZpyyLOlZqCoan8AW
	 0tIawm1brovug==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH 2/4] mm/damon/ops-common: implement DAMON_FILTER_TYPE_ACTIVE operation
Date: Sun,  6 Dec 2026 10:23:38 -0800
Message-ID: <20261206182339.86318-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179649087812.104716.470941636811035781.b4-reply@b4>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 316FA160006
X-Stat-Signature: gw711bczt4eprqk9dptsjddqjz1yqmey
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796581427-547398
X-HE-Meta: U2FsdGVkX18aSp9Iifls9VCtzyzzQEBjrybbXJ4Xi3Pv7XZfuXYItZNuM0j+1At5rZHZLK3QoUhZ2+ztrvgs298IOJIZZ1XvsAIUPAttaQ6tBTUKuHyf/W2forST3uCFQMUAHfpXyy5shjr/GTr9tHRPIc+YFvkq9I1at1SM5d5ID81aAGPKVYbbA4kBlwCcT5PxYC4+L3/Cm8LqJ4rWd8VY8SyyAI9EeOsNp/A/3PEyZRDQxRX/iwhU8xwJjtqyIVQxrSrvHcs1VQmV8RZgrBxK4M872w1UxiaNoxzNHVAXaVnVS7F0anB6wMOuhR1KOGxPk0Fs9vhB5B+Unt02fWnvpekQ6dj4ph1QrZfKQ4uJuqZFYBkwlyjFvIpp9FS7tL9rshR6gNacNubTAe/zbrOBLZIJusdDiiDQGIBXVx8NSQV28dbUF/uXgQCnQE4R4HwWNmT5ZdLOnlyxB+p36B4AetPVGHcQkInBBdpL7pJPZWPaiN+OAZJDrvSUF9iyJ/qEidDQGqy7DVoV8lAtUBcOyOEB+07vNxUzMLKBIzZtbWrEVxv8OzFuymNGOmU35ReX+YESf0K2dBigxtH8VbTkbmwTzIggDD96oJRtfkDOdQKXP5jZIMhw8lgzxUvpk9lGm1J8ocVNK57bEQRt0QaWA2qinZziZfcBK4v27O8mhjLiz5y1z8ztz7wiqXjOyt3BJHr7/iS3oPIwRI3fNKPNv+PvrSfuM/ZRxatNQxWfoy8VAOm4cF7JkO5QsApCJY09CJNIM2qD3VDxoZINuBV8doKTnuFElc9tPJfjEcU9lIT053D3ZWeC+5P4gdpprYW4UAmSlidHHQnzeTHFLugztydDULatIa3s2Zxpy8uA+1/oEGyIKROALvzdwd8ISkJUERqSN7hxqZ9i9AzDoME8L9qcsDBENPbZrfNZe8zutkBImUnXPtiMXPR0goGry9RhoaPdQShdW48mEDf
 638u2c8G
 71nHfCMqgQmYSxnLyEO+kFJCOcuJWwxDqo3OkBd7BdRb/N9oEOMvTJ3LK3w0dTLm4e7njOrefy46uqvzpkf1Q8sVqEePP4lLBFBmqIsxJxcdaadJIVXIobaIXGmYUUIh3IfRcO676MX11hlYYRQWBH/dY20gZpUKpbpNnhrdpEM90u1R484qqIWipQYIbip0/g2Y9wTK0B6GYaNReVZ4ApCLflMuVj/yHxfzuLGuKaIz4HyXShpNDauHbcRH52jqXUZ1bD6uLatRghpueHPnssMJuf06pI8dr6Uy76dGu83ecwkhof7Ms4ef/+LHPliCdsg5J+MLaSk6EQAtSq/oIlEbuC7OwmGOrz4XWufObVydAuGrd3INUFZ+j5c9/OQIaJEQycQWR0mav5aZl/xHgT/DKL8ckbmCOSM64Zo2cyXzZo20x28eNqG4Kxu0B759NUtzeuHX0S+HVYtI0XKZQc6smhQH/4DvKew1lyg7jph2P+0HtI4cbwbajhmpu+ZcOEXzR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 06 Dec 2026 04:14:38 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> 
> On Thu, 12 Nov 2026 21:17:08 -0800 SJ Park wrote:
> 
> > Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
> > to show if the folio of the given memory is on an active LRU list.
> 
> Looks like this doesn't work with MGLRU, though. lru_gen_add_folio()
> clears PG_active when it puts a folio on a generation list, so
> folio_test_active() ends up false for pretty much every folio on the
> LRU.
> 
> In a QEMU guest on mm-new with MGLRU on, the active probe never hit
> while meminfo showed about 130 MiB of Active(anon). With lru_gen/enabled
> set to 0, the probe saw roughly that amount. The existing DAMOS active
> filter has the same issue.

Thank you for finding and sharing the issue, Aveline.

> 
> Since some distros like Arch enable MGLRU by default, it might be worth
> handling. Would checking lru_gen_is_active() for the folio's generation
> make sense to you? Or maybe just a note in the doc, if that's simpler.

Yes, supporting MGLRU better makes sense to me.  If you'd like to, please feel
free to send a patch for that.


Thanks,
SJ

[...]


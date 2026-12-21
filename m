Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E4CF606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj2MNG/i
Received: by kanga.kvack.org (Postfix)
	id 68BF16B05B0; Mon, 21 Dec 2026 09:18:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63CA06B05B1; Mon, 21 Dec 2026 09:18:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52C1A6B05B2; Mon, 21 Dec 2026 09:18:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 32D386B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:18:38 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A6D561C5215
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:18:37 +0000 (UTC)
X-FDA: 85568195874.12.9689354
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 11862180011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:18:35 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Tj2MNG/i";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797862716;
	b=QDFXwdvazZvhyQrehRVPh3tCpTrxFKCFKSuvPB6HpGFCpQ4L1fdXnlpiyxdf4OIrC78igA
	cRpo248w1Cov8fLCOPG3YVGHEzcOXziNXRAzUEwKGvwSFukXZVVccm0MtrlfW9w+zmHbUs
	Q1tK/AMm9sF3sIsIeNf6Vdr6yrBIPLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797862716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IqkteteYAxPra4aTKG3kg0rrTV/SmDbRJNXeOJqfgP4=;
	b=rNGQ+KDH3kz8C/97hAF0dWNunM4K3G+LU3TMP7D/61+R9JKFsXeB8Ua9bcfuvvl3tYmHta
	bB1tMxmS4vV1O9ZkgAMQSU2M6Ru3Hfmv+VbWL9QQwlillJ44Zu9WNUrHKbtEdbvDOkwjRs
	CHSGRsQaK4EwCU+2omjyL2ngvozuMOU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Tj2MNG/i";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1DF961423;
	Mon, 21 Dec 2026 14:18:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489BD1F000DD;
	Mon, 21 Dec 2026 14:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862714;
	bh=IqkteteYAxPra4aTKG3kg0rrTV/SmDbRJNXeOJqfgP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tj2MNG/i3aCBGtYY9TFXke/PRsh2qLUM1Lf1zNve+1vpXiIDSzcfz/BSr7tjddIG6
	 j2Nc/z00Qc6YwIINhAEvbPCCZVDTCce8RubELU7lf7WGwz74dP86iWCIfJIr03LodO
	 mAfEJOOVULNacLqzxjqdI0CuLmAqGunluqGn+XlgzhS5V79y2Iz8cEMdiRdWp0JwR/
	 PE+HfvQxXd8Y18uhwVg6XMHXzR5bsyj6gr/iTwvRM0czdk3Rnwbfr0KmJqvrBqoCh6
	 f58wXtD1WZvdk8q/B7qUZfQd7IF11GdT7M3SCJtsVuSoBqdB2RlkFurB3H4yye38jh
	 V2SPZ5VLhbucA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn dump fails
Date: Mon, 21 Dec 2026 06:18:26 -0800
Message-ID: <20261221141827.98150-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221083400.629876-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bjcmtdmfocek5r69uyorwkurg86fkb13
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 11862180011
X-Rspamd-Server: rspam07
X-HE-Tag: 1797862715-673187
X-HE-Meta: U2FsdGVkX19rhQC/bCs0iVUq78LadRXw56Eg/D/rGIiAu/S3N+LPb0MKyrn1/HGl4EDYAFXd1zBhyC0O3tx9haTV5Ae1nAmWBXw1hXWKnXvexFOvQDnV93Lbo8pQJLF4Q5HlS2gB/rV1TrHbjqGOj6XBzky5Zr/HxMuhZYiEDZPPblXsbpP83Ep1Zlf9rnTm6+zV95tZ0OXFlVYzhXtkp2JzZ89doWgvOlZr/jAbYEbsgQfQ2DC5CDp6wIgkXRnWSpZ1DG86GREeCBmU0A/FXYDSQpBESZKPwf14zH6ZIkMal6Rehor9oFwshTzDKacRraIJKiHCgGFrnRAPxVwyOQgosZK7epdnTGV2ZsPoSLyZcrz6/79/VaPcX0xaBJ1xhvnjuHRZYId223EaJL1kBbBjqgpAMBOYW/cLqux2Ciep7iL+kE8JmXPGxPl90Cy2qKNrpw3POqvYmZ1W+nNGmsGvKQCKaumJTDDTjPnTbFemDAnXJNGqa+JK8IOHMBQLGzk6ZOPeDNWd4JQwTk7Mo+LfukikXi9zhKFl9E/8jt3NrcF5bdQBCi6t9i0E6aK8EMtxjqGoCnw6ZsAO9+m5bstwAKeGZ3vZ0VqY1i7hKreg1QSg6iFVUxG4asHhzzNQM9F/xyz2SU2N+dVl7jod6cLgbWCf4MHMQgS1K06+lTcrixHkRzyjHmS2vP3+rDRnnlpiqP57AaR0gEnZy+NjkqcV5I9P33sKFDeT9UUELF8Wy6T/WIypr3ZnQWw5H7Vx0h+VLgg7CsOfToB3bzhjRbiEdlQuGUhka1q0vhz6irNi7Yh07Cl+jtR8E7QuRv7MLPKDLT60blC+6NocIKVLBOOnv3t4eV05emhf9LsfhZqJ6Wfy/OaaJtUk4ZaMHWkuDdETO+5nkRTG55qOqeFCFb4uWmhTpoxXmrngb3MGdhXpTa3B/F4U6jB5vsQnqHmcUKOHgJnwU7vqe1tsRQ7
 lq2y/QwP
 b7CAQwANu9SF0Exn+1TghrugIyDw3pS+uIE/JRtdtRrVyy3e/wzTZpnhX6QKLH3hNJ4B+hbTdG1A++rEkWMJtAifR3Q1SCD8ofHcdstcgr2G0scBmacyTkzRYAnv9RRTyXGwiOq/JUaGiX058wxfQFJxcpqV1+MsgpDFTQE+f66gfPF6T/ugVd90SEPOpA+QNlOTYfw1UtiPl6UEIf1/HE+/UXCBGZ/vvk8/ZWgp9BLYt8ZuEZdzZoeiybffQd/tAOKyEz0Mo+RNSDcGrM77Va6320p8KwbEkunOXCjvFEvti65QhCwzFYZic+k7tDbb+tHD+B008JXhrF5KVU7zjhrbmiQXFFxioTSOnKvtDOtkoOMNPZsXrdhPFklmIW7UE5Ef1mOvTETQou/++8pAnFeMgXT0fh2qsFJ+bavWtuj/AryRa+4ysIaB1Sn8a1oI/WztKO/U8LoLM/hDC1HmbEiWeF1hXaIuhethG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 16:34:00 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Both sysfs.py and sysfs_no_op_commit_break.py dump DAMON status via
> drgn.  They exit with 1 when drgn is not installed or cannot be
> executed, which the selftest suite reports as a failure.
> 
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.  Change the dump failure exits to
> ksft_skip in both tests.

Looks good to me.

> 
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release,
with the Fixes: tags that Sashiko suggested [2].  I might make a few minor
commit messges if it looks needed.  So, no action from your side is needed for
now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates
[2] https://lore.kernel.org/sashiko-outbox-281258@kernel.org


Thanks,
SJ

[...]


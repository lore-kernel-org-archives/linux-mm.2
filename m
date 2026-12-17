Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79EA4606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUjiRRyE
Received: by kanga.kvack.org (Postfix)
	id 8D3516B05B3; Thu, 17 Dec 2026 00:27:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AA456B05B4; Thu, 17 Dec 2026 00:27:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C1FC6B05B5; Thu, 17 Dec 2026 00:27:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 55EF86B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:27:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CB252A01EE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:27:40 +0000 (UTC)
X-FDA: 85552342680.14.7CBC9E2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 30E81100009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:27:39 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUjiRRyE;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797485259;
	b=dk/oy2wD5tiXst6e8TGmZacANg0vmixQMpKrM+kCseaXG2dshUL3uHB/mbDKCT9sD1KfQa
	9gigVSECcsOZE3rWUDBB9tecpIAJo9ll/AjfgOP52JQilk2UGAE4w5/rZ0Se63stpypX7z
	nh/7QJFou7jdcPiDYOEE+ZF51iiWGK0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797485259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mr0N9cywPMEVGZKQY2vwOCOASXXJfP4xSVX3vJ6cgnA=;
	b=mCzrr3ai0vhVbMTixmRD3xTyY4ZTltvPdIYwbX5/dCxS+/2vr0H2rYfellahGTqPQSBtjx
	nFXdZGUkI0b82kmBMC9XP3fiBju+ZHNFiiyccsWeelVrWqcFEtoqcktg+BdA+BdNlWn1tu
	up02A0O9q9FYJI84RtrkDf8pPnNLz+U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUjiRRyE;
	spf=pass (imf05.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B0FBB612AF;
	Thu, 17 Dec 2026 05:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319231F01566;
	Thu, 17 Dec 2026 05:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485257;
	bh=mr0N9cywPMEVGZKQY2vwOCOASXXJfP4xSVX3vJ6cgnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QUjiRRyE3fMKMtXBMgpohKSYyk+Fw/dW6AykRJbTY9w8OHi/8LDR6ISLdXp2Ev9y7
	 pbASbcUln7Ma4GRfe/jB0iAZuUNfBA//9cvCVppRzYgPAQLrIsIy5ukr/7sbs1VDWO
	 id0Zms6R+xeGPkCPM9fZ7qDyC5d5pcpkPqVe2M1nhfFXKCq1i27Gck2fah9R4rHaeo
	 J/niScpzTewP133JF8nHjB99aLqNc1AHGV16dM8hevrWAH1RdGocXQozRJvncKHQmA
	 ECfES6oN9Tgc23OMBKX6AmdmUhWvFC1XLZH/eu4zAVp/O3qihzII43pMr5vLulcWUW
	 ZSXPVwaeIkqaw==
From: SJ Park <sj@kernel.org>
To: cecwxf@gmail.com
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/damon/damos_quota_goal: fix false passes
Date: Wed, 16 Dec 2026 21:27:29 -0800
Message-ID: <20261217052730.161009-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiuJ6z-V0uUXA@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 30E81100009
X-Rspamd-Server: rspam03
X-Stat-Signature: tn8o8z7dy1xpkxeedq65y1rrx9xz5qog
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797485259-892846
X-HE-Meta: U2FsdGVkX1/sWfNGZ6T5GXhpGLYK/esZdQjrzWZAHO9ifMUdvwMy/dzAR1c4zvjNJNWGRj/qUC3Lo6iCnfdbRKlEOpG8bCdqxCERIZeqkXom14NiyIEPwJ4NXgL0dwzmG5BXUi0ccp0IUNUUHqd6yt4QefT5ZUJAcHm+/h2moHlz8FFwgGWm2773u/PntIPV7IWHKphh+bm2Rt8qgaXqhyW9Fc5q+NI9Jj1izd5q3jGyYbRFzvuTE3mld9tBOTseUh6rKn670+6emlXD6+B0yvbPeSpN07mYRFS9Y9h4/N4tt1By9D2mERbdBX+2wR6YLEVtQQFTjIX0nLx8fqkfRCOKOKabNjSvy3//B1tqnsepj5HtEUNJQPzVC32eMQxeLpAkg4noSMLloeJmT7nAkt0tykmglKASLna4uaazFjYa8ilFdc9K6Pt12CyEcIa9qEXAzCZiH5anjqwHsM5r/r+pQEJ6IKZ4Uowywlsr8f3NtMawElCZr6JKLKkw+L+nYrdKnZbGCfXsk5bMJkbwRsQ2Ie0jE96UH9x1Mzpw7XGNkqeIp3y/NBTvS9H7znb371bKFgIP5O9ah3qi4xdlxFMijdwY9QA37Yf+Hv1HlaTEZRn+GPZxctxofou62ALigPag9o5WIAwR4l81AhGswGCx6ZETgC9MiHi92qU/viK5d91AGJ+Cn6h1Lm8rTDrB10t7BnxQW+NKGWQjyMTZhqU9VkUQHKz1PliD7nj6eYCiyZke7CHIYJ/CIzv9yRgPgS5vozBoZmX+EDilB15CVjYvyyynOmktpxu/d2GOVIG8TyYOvWPT215Dqw5xjQcEIepGefPzdCM0SuBvI5PynApSLof0dCCMDl6554BRsuboQAvrJyICSiZPWyUepI5OnHLoaJqr0e20M4Gr0ncL4R/0oUTUlOXZTjKuwtXXBC5RTdTPK0PEFCq9vQqNH/hEHmqqUX0WyN9Snix0ayU
 DyHZLDFE
 Fyt+gdMGUDoBr7Ru3qFbxbEN8ck36jbWETWIPBdOu5qvdmfUv9lKL9uneiYfXcfj1nDHT5kGJN8Ccu3yRym2YcRxwO1LVT8VN1s6J4QYtes0qSK9ro0cn7M8JGysg6lVmayXz4nxby+S2/l6r0ECVUN8Yeigd4sOcRixU8Uc/dp2yeZ7nLbFQBrPlDXKuywI/cj7k0mHjZ+ZA5P2Wp4ir4PjaHb6o7IQBGwostc7xp3TQeXMoF/CoYR0DJemgQXqItwnTysyt4M2rdNwhxQDU8isw1khuDTA5sNzobPpS1yzzJhg9Yt3mURasYo6TqLLqrHBhs1cK2YXuGn7y2+oMV1tn/Z8S0lQjq7pgPA4xk2KWcMvzCyb2dxeubzH8vMBB9XM28kuCUmbeglUOMg9mM6E4jn3KvotIr6iEb7lVOEaWWy5sFJqQTLz9E6E9nJ8h1CXK/UmWDmhbqYk8PlQfRbWQAjbR5yYOjnZTzmBxZi8PC/2Fx2SuEIjIeukrcogYP0bG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello saiph.wang,


Thank you for this patch.

On Wed, 16 Dec 2026 18:24:21 -0800 cecwxf@gmail.com wrote:

> From: saiph.wang <cecwxf@gmail.com>
> 
> If access_memory exits early, the test can pass without checking
> all quota goal scores.  Fail the test if access_memory exits with
> an error or any scores remain untested.

In my opinion, the purpose of this test is to catching if DAMON quota goal
functionality is broken.  Hence it should fail only if we sure it is broken.
access_memory exiting with error or too early is unfortunate.  But it doesn't
mean DAMON quota goal is broken.  So I think marking the test as failed in the
case makes no sense.

And this test depends on some timing race, and therefore anyway not very
reliable.  It is somewhat inevitable because the feature that we are testing is
not very deterministic.  Focusing on true positive failure is the right
approach in my opinion.

So I don't think this patch is needed as-is.

Some people might argue the meaning of the result for test pass is unclear.
The test prints each score_values_to_test test results to stdout, so there is a
minimum amount of the information, though.  If you think it is insufficient and
this is really problematically confusing, we could consider adding a warning
output when len(score_values_to_test) > 0 after the polling loop.  If that's
the case, please feel free to post v2 for such warning output.


Thanks,
SJ

[...]


Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B758E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euJrQWeG
Received: by kanga.kvack.org (Postfix)
	id 84BED6B05BE; Wed, 23 Dec 2026 09:42:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 822C56B05BF; Wed, 23 Dec 2026 09:42:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73A136B05C0; Wed, 23 Dec 2026 09:42:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1F2C56B05BE
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:42:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9F96FA07C6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:42:55 +0000 (UTC)
X-FDA: 85575514710.12.6601E2C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 979554001A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:42:53 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=euJrQWeG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of cel@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=cel@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798036973;
	b=PexmKuwkR90BBBJuC3cCXcfkhdujLZ/MppqS2wdU8gc40GlJxeNc9kkxPHCOT+HOlkcaWr
	7IxNHk4HlF256HG8EU3d2l2AY5eAn0JmYj0aNMK1CvnSNXYdFf3uaP9qCMPhpTz5E93oiO
	Pakdjg+ZgxN2uzHpISXoc1aLRjlGUSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036973;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EgNKiE+ZpDXOQOji1dNNm8aZUNykRTDNa87gTfNGgR8=;
	b=kHJinkGTtlQZkebu3lw7jMz0qiU/KyS1B1Bd+tF/ndVdygMNJVUueVNUTZL0FnDNlRdBdz
	R14HhPx+TqN+OZIjS4/+E6jQI2dPhe4WicGIyzSilHXoZTsxS7QGt2ie/qL4gmmkRC0yoE
	DHVKqyLysWz8ct/h+E0N6JW+TsFmKJ4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=euJrQWeG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of cel@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=cel@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9EBF61D1D;
	Wed, 23 Dec 2026 14:42:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223C31F000DA;
	Wed, 23 Dec 2026 14:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036972;
	bh=EgNKiE+ZpDXOQOji1dNNm8aZUNykRTDNa87gTfNGgR8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=euJrQWeGTZxtv2bQxdd1Cv2Su/8bujHnI/ZV6QKW8vq8jXlSZkIzpXFX2HckL5hM3
	 JkSdPh+uJFnk1zbiDXWApxyTmNOtDxsyXBJD4xarNZl+EWhGz52e5PHpjmFE+53R2V
	 ZUjDQpJYIUyM4Tt+nhb7FK92YwNavotxuKD/ShoK2Ue0zVEqPjAVxmdsaSusJz63+J
	 dH4bKqtIVxEDE0/Fg4pAqmjY2kp1hzLskgcakFULNBsjg6F9sD8nyRE6PRbfVma9nV
	 4GvZpTsmXafe903jjwtj/y7wdtjv48qDMpHRYAaJl7bWJSE5JbntbEfVGDaoI+EOTU
	 Bw/gnRgzSYyTg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 6DDBEF40068;
	Wed, 23 Dec 2026 09:42:51 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 09:42:51 -0500
X-ME-Sender: <xms:690ra5DdVMHVSRa2SxZ_sw_hokFs4kSbDSo7DqTxcWYYTRQOUcozOw>
    <xme:690rayWKgIw-8y1YbcbDTXagP-0_0H1ue_DpwFBwmSnw-xa-3a-7iwr6IswntKif4
    uqrKCqygEc11VL3laW03wVJXYPCr4nXAflZsF0MJ3X2UwcbI-nfEQY>
X-ME-Proxy-Cause: dmFkZTF4EvLtLAWX0REz2Z/Nqsw5PwtyRjFo3megf1j6IZRHz0fo0t+qA8NJpfl8qQQWzb
    50uy41kXqVv4fC0BoQPaIfy9EGKiffTE5jo7OSRdx8uHYuR0bOkLxmkpYeiPlAbuv7wK0m
    XJofbD8VPJJwwa6P2Fpq5a4jN5PSUQWQWF/LMpteMKaaTOAcrH8petKDB5Tksp9XqZNYSK
    C8Wb1f2FgKCrfqXaKVb0Nfn6iCGdSYs7zDrigWvJy0GjCD54mmpYy+0TTClGuWCbkQ6OJp
    a5m57KQuN6KOwmJP1poiCtaaLJ1vpJ/67XPbQ8NFw8PxiDdY+DGysN3TUuqq9oouwXfSNr
    EqouxCPiPc4ANbCs7jG7QXBKXrazRAjogfqoASzDG5s8yUoAcM1GQIIbQZT3k/PzQGxnRK
    TrOJbOxy6LVhOmRUtZ81Ic18PrrPz84UjyjQwJuP/CzYq4MeaPjpJrLg/WRujTtFwN1pFB
    rZUbR/1kzGLBQmjX/KT/E8nezjvKAiyUsYQmtb3zFKgZRHldt2d4SQ1ZsgWUM5rXdixANO
    C0VJm/LWpLoxy8C744PamVic2i35Tx/lWBcgpL2ymtWdUnaWxNuArF6hEnobYQ7vnm1X+I
    Rs/zrkqhyUyxpSomtTWkta+cgbQ0W6mfP3Rgm10XRFs8JbS4CHA84bl/XDRA
X-ME-Proxy: <xmx:690ra2tHWPfeKVDLx3EE15sNmXIs3wt9PmCxJ7dHJCMQO8oXENVXTQ>
    <xmx:690raxcCZxrPbOM95LGD0ti0vUqv2dAx_At7vkH74F2l30b1hScXmw>
    <xmx:690ra8n2sDyuma9yFHXdpkzQGtBaEmDH-FmAtIil0THLS-77YE9UzQ>
    <xmx:690ra0C6z2bKfLK6wyy-1yb_f5Se5ToN0ggvGL95W3Coc6MMbxP5zg>
    <xmx:690ra2OPQiRF1TYdvfrqclPpxL8YEh1foxaw3nQp0EyiOu4041mCCc25>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 50BA2780075; Wed, 23 Dec 2026 09:42:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A0V41plNWars
Date: Wed, 23 Dec 2026 09:42:31 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Benjamin Coddington" <ben.coddington@hammerspace.com>,
 "Christoph Hellwig" <hch@lst.de>
Cc: "Mike Snitzer" <snitzer@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>,
 linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 linux-nfs@vger.kernel.org
Message-Id: <b3f82396-2c2c-4e21-ae13-8d9b06692b6b@app.fastmail.com>
In-Reply-To: <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org> <20261222070233.GA7845@lst.de>
 <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip redundant
 DONTCACHE kicks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 979554001A
X-Stat-Signature: r6w3e584o1xgogs3yw63jw4xn6sz4w7g
X-Rspam-User:
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798036973-229871
X-HE-Meta: U2FsdGVkX18NV+Y9anTw5J7LaI6y5rnXxKihuqTAsoeM30QS06qf+xi124re+8PzUl0DMbIXlKzjxwdIhnQJbxzBRcs22O1BH2xEd7n5tIxLZIIOSmdRFBHCcf0k46JazgNSulnN7q4dyRYcyDGZn8WkXETcQRfv1m7MF/NziTtFEVkC8gnrZrhAVzfCcQUrR74Qerph14unp1Jhz3tWXrljqYlxlqh7Q4q7CUMVtIYAoFrH5s3pz6aoQMI54IV0bjX7pA3YtddaGazSkKkNQPz12Ytk4dahCCgVJdaqhBHRqfZJFyzGHYGnd3V/K8X2Cx5lGosIvZG3nNcUJQbjVCLvwvoL5icfNcl3bLL442BMldXfEb3kp0VeEytwcB/Dg1w5Sz/E1iKTyvd2Z9LNYB8SuJC6g9FxuYrEijPZXvCUxqVavhqSg/KzZXYt5DmA+DDFgQiD52D8lbayBpeZcwcLy8m2rjZol5hP6hCQbi/nvsXJtu16KBkgpb9FQ6lSbTCEVqbAroEHEW4TaPPUO5NoRtqeNesVy4nqlJl86A5wOX7fsnZ+xqrsRZkQw/GLwiBFhT5N8MjlTrPJ5l4O8I24zZkPJ6nzS7ZXPMrknd0k0pDsPFbJnI9oFGNtJi5JSpv+S0eM/3qETOCG/LJ2tQ8S3YxUeD2IVOCJ28AEF1f5y2W53AaRQPCj90RtjTCSkr/Kae8Rik1e7bIrsGXZDnmGqPWyvvYTvHpSZE8yA8Y8GViECNftm/9zuV34STLCjQNZeNt6UrGG1ngZshLLp6A4dveNnM9Ooj/9d1y+Y4UOPuSfCkiyKrnyK280rjzOuY4RVG2+NfOCRFYi29mMUQssQjBfM9nia7MtMK9PkMDLf5/rlWLCzs+gbvX8jGaMytBs3wJu2WMOJRaXGJiICYc7OOdrrmB4iWIzADqgt78batj8gD0PjoZ4/yAmbFC1AZTFH2QnvjF3QrVHFLG
 jcHYTENB
 BtPxZI4NxLw+w6lhPimrch5N4PdKyzxA9AzTB8rNZiV5L0wqN0NodXyQw1pKnFmzhl6Gbh1VIkwMp2RZ/Dk7t2HrfmIQgSth9PV5b2GhR1fhVjvpzKnTuMZ2pywPOcguyGJbHKF5Nuj3QB8pt4NHR31siA3WQBk7hmSzbbuK4mq3TPKbZPasWZNMtm/ZrQZtNce621cP0+4TgvNiGakrAsyoPmBmUh7KBQkZlXTP9jyoUx2I5L5cG0VMMuEIuWKINNvk2WEafm4Kw0lIxPYpBi0jBbFoMwOaG9mUxZj8e6myw5l7b6dkxmW5gae5Cuhl37nvH03jjlRfS0zp1CJ42DrGPxV0Q6U0rlkNuElzYd0Z/4ilAtnFlTPSomCCJFpdymDC95jUdnuzoUu0UUQdvc200aR0FI2fe1v1spp3ASzq9A5XGrGSG+MA5ojg08EmODMj4sS13nhkwKnBQcBywjd5Fcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben!

On Wed, Dec 23, 2026, at 7:55 AM, Benjamin Coddington wrote:
> On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:
>
>> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
>>> Can a maintainer please pick these fixes up for the 7.5 merge?
>>
>> Only 1 and 2 qualify as fixes, the rest is still as controversial
>> as ever.

Breaking up the series and moving 1/5 and 2/5 first makes sense to me.


> 3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
> reviewed it. What is the objection to that one?

This isn't an objection, but pedantically speaking that isn't a fix.
Neither are the other two: you even used the words "clean up".

But I agree that these need MM maintainer attention. <nudge nudge>


> Mike, you might add that to the 5/5 changelog, with the kick counts and
> throughput on nfsd-next.. I think 4 and 5 should probably go through Chuck
> with an ack from Christian on 4/5.

NFSD is lower on the totem pole. Generally subsystem maintainers (eg,
VFS, MM) prefer to handle broader changes themselves rather than Acking,
these days. That's why I asked that these to go through MM rather than
my tree.


-- 
Chuck Lever


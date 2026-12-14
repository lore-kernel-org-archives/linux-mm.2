Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1E44606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuIAROwF
Received: by kanga.kvack.org (Postfix)
	id 1E2D26B00EF; Mon, 14 Dec 2026 15:06:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16D0A6B05B2; Mon, 14 Dec 2026 15:06:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05BF26B05B3; Mon, 14 Dec 2026 15:05:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D2A466B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:05:59 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 77A461C3D46
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:05:59 +0000 (UTC)
X-FDA: 85543669638.16.1806214
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 62285A0010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:05:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IuIAROwF;
	spf=pass (imf25.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278757;
	b=bvLqy+9xaxmcqcOQ407XCfe3kwC02e6IwH8FSxsmDTxCbp0Soqs79jao+QKlAKLllMBUy3
	SIVzH/fhzWuR/pEyjnw3V97uuM3NIUTpfGuIjbkp5jGIEd1lPB7U4nDAtwn1WHuM2loLok
	mn3SOuzMlqjmLK7sOMwL88MOe+CUT8Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278757;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nLwvEdnlPZylQl60KDalx79DigXEeYva6l2F0FDuZcg=;
	b=O4I2l7NC9aLPjtvOb9qgircvcor+ChchvzbkmCJO4lSqcJClX8Hz5UW+yBA+w2yticatse
	ByDWylN3WBtvKqdpf3iLt90er8KwAra7DAGIW49dvJpCtjuZ4j7vrFUiozBenQM5muFA79
	C7B378ioMSCjIkSTPbs24FU1G/rkef0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IuIAROwF;
	spf=pass (imf25.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B14E4491E;
	Mon, 14 Dec 2026 20:05:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D5D1F01566;
	Mon, 14 Dec 2026 20:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278756;
	bh=nLwvEdnlPZylQl60KDalx79DigXEeYva6l2F0FDuZcg=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=IuIAROwFh0YS64XsMMj6V+0b0C/LUdrSAsPy1Boxwz+LMftdoiHWqkMi0bWnzIRCB
	 FjcgyUcqlldvPDyhwfR/MQMHT73c+ZdYrPRjmFLf7i5vQNC61W7TLdH7XmAWIc9IZo
	 HvxUV72x1ri78yzopn/sJhWvyOQyhKfjP0dMaWllpq4eqxkbh0MdfTw39b3zIXTycf
	 tgZkkp0wxK9Z2ZKhJr21u4P5FmigINIsX3d8oGwqDQiCUb8nL5/03UmnfSl9VrJbKU
	 /9DoNga+l93SwAeCzcFdxI/0Mb7Twu2Z3rK0fu6Z+aLdAqbpoNAVTewfgsnMwgSuuV
	 iEON4fw8I+2rA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A1C3B780043;
	Mon, 14 Dec 2026 15:05:55 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 15:05:55 -0500
X-ME-Sender: <xms:I0wgawtd-2ol_7ozaJxMsKPs5hhPp9HbUN_Fd9Sc6FRaHvmqvpcLrA>
    <xme:I0wga4RTUY7mjm5TInhmoPWpn8ZSStHgOsEUFx7oXoyfmKkG-UUwzl_tJ6-kxwXhM
    q3-Un3O-IYtkgo38S2gybOD-l9oR8N9Meo67rlWGUt29NH1W_uiyt6g>
X-ME-Proxy-Cause: dmFkZTEKeMfA4Bdq7/57lUNtoe6A5xwxfqoVRafp76YYZxT9bN/z4iORuQy3AIDnbbU+ON
    r6UKeGycUMmSMrwf1CQMDo0OTjcgdufKDuMDA0kIcUE6qj6cJTAQH/M1KBMb46eDjXI2sm
    TIUT2EQ0yYXWR3AvL+e8qLjZImPncS0AQ2QSQNmq0NU7pcovVDOS8o7NNquzr3uXfI4FnN
    JpICi1luR8kjVJP/scVFlx0I7QFp7RhQ39IMEppBaiBS4iRT2rjA3zjjfHzo3GmlK2wUhh
    9+eHHT88PASrOVCyMlO2j/QsbbpSwkZ9aLoZHrp7t7yzEeQW2+xA2pzDYqgkpD/GQ8jIJk
    FeKhDsdlV6cFwFV96qaBAt8Xz+Wtokc+gVzjvoXNwRDwfNQVw2J8xTF/xSFUWNet8iJbRC
    MtyVkzk81GGLFIm3h6EtJUDHJcypD62KynBHo8t9Niie4WUfagZOHgouZg2ZMkRCVhiRWU
    LLfTZ5M7BTsGNm51o3+74vSlJ7E/GxnJGzr8BWZ29iMJItB2WgtQh8ATPkJpQPUaeRggA3
    +svU0WJuIOP0w5yIne7GXQyeiDG0cEgyvERYefumcCbETPHDZnj811plrMSbIDMsChlGGl
    WprX+X1N0ZDocbrfA52oyPYFKkDsOJBeJofXWReJmN5mIi9wHZCyD3P0K47Q
X-ME-Proxy: <xmx:I0wga_HeI2IEz0e_h0D7V9BZb1v1bM_UnAUI-Oc8rJLevlDtBhljHw>
    <xmx:I0wga0dEvbJvJyztORGzZ72ZKwG91KAndDr67QIakLcT628r3REImQ>
    <xmx:I0wgawrq-nL5XiVgiX70JlMnRC0lfA2oTDuYiv4znGlT8fDkSbET0Q>
    <xmx:I0wga9AgvSImWq5TYSuCvDArnwBgOnJBwizP4voYV9ZqKro-_k_-Cg>
    <xmx:I0wgaxf6sdKcFS7qrCpl_VmHdxo5xR4XD2c2BKyoXG7L4eojE9T5LRkJ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 71819F6008B; Mon, 14 Dec 2026 15:05:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnGefZkeHgAJ
Date: Mon, 14 Dec 2026 15:05:35 -0500
From: "Chris Mason" <mason@kernel.org>
To: "John Hubbard" <jhubbard@nvidia.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Mike Rapoport" <rppt@kernel.org>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org
Message-Id: <1797277056.1.20537.0@kernel.org>
In-Reply-To: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xj7dj5x9umgorcr8quo7bnmewedta76d
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 62285A0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797278757-672796
X-HE-Meta: U2FsdGVkX18L1BmGAcHAzCVwEQfciwoglmSL8hc8YIsVCJWwAAlZafyFQ1oIn5hPsrIELNFmtDvcD5eliLfj2RZCNgPsEsR0WyebzR4Y7M8s0KLHD05Tk1Sd0bLGlf+NqaZTYMe2bc7ljVvhFXlIjy/YbxiyhME+ow8VV8iAnqkW5lDmPi5etDeki+H1n4qX03dSG5G7Bn7yNxwWRBFY96TAd9uOalFvxRfvIqlwJ/tX2s6ePruGRUJuFIS20DjdSXHAFI+SpOccCS84kbkH3apS8i8YGje2Lia4TL98/1trtLt2A8kw72w2Ayy9BnR/iYcmFdAJvrL5Ydbv+opv6Z3qWKY74wSkYT7KaTIN9Qm1wYx3YUIzD+/rNWL8lLCDP6/E1CZlAQxYOaw0BLSCSZH1Gyfr10RkICsheIp8AGOWNBfBMfMFnlbi37nyDnIaSDTDpHiTqfAdfofPV3eSBcdEsi6vBorTXW10kFSlSNa/8217R04VM+F8IrWgo4JvpVto7yWdiTuR7E+U1zpgXOpAgCNCstxnzopS0P0UCxN3Whm918HJexgsWvw+JyfEW9VNuj9RnjO3N/fRzPAgGCObXbXIIdho5NksWRneUiVC/8//Wa5P6Q2G62zW3CyjCt50X6AdVeT0QzzkI8kz+lXetR0GP0dAuCCIjItLoxcpvHkFfC3yafFFStBfCp05QFJGdHwU4zBd7TEB4W2gm1cFgxeas7DCTvBHnEURhQneptGaEbH7KhhmiuhrweWMqEIQh6tKeROFToy0EmqiedWfe7ah5MXack+EypW8QdCixvA1b9Q/q2OzAOK6TmOFqGqbyHSjdi9ZRDMs9Pq/+qiyK/JfiMTUTsgKWIkw9+enCgJ68R99Y12NLmEB+Vz8d2+kVrA2uYqyXwJAbEgrbAr2ojo3FEx5oWrbeRHlMSFGO/jG7Gg4K5YioLKc8sWyJaF/GkYELSwZ2EBlKTA
 gHSgQV7h
 RzOe7Qkm92kMJm9oY0o9d8+YpwzSdnEmnJi0rDhZaboFmyFfiefCGrYyAjuI/O9Lcv+4oy8JU6EecRUQOrseWIpN9vJIvVFcGG7veoNfaMvLyhAcSlZvxAWDlUCd83DLMx7Cy4Z3I4HlL4Wmcjsve1Gqvlh9TbQgl+yTFXIcya3rmWbOSSdFx0I1vFXadDpH1mTm9tZakK3Mw83T8q4yksH+H01asmS8iG0iYYyD+HKrpT6lvVpTUyYMj2oNn/af+PQcJZiIxyK/S/DRP/GDkgl7ELSb1zete/9f6UAYt41k5iZYajvG2yuutpPB00vuRyM/MQ37aPhAEXWe+RQQG6YMjOenPQeZ/xT/EYqoyXt4iL/Lz4xdOm7CoInrJ6abp9Eh1IppYPrzUPIqDBbfWymejAIP4DOTRn1ZBRsMYB32ziFR+/iZH1s30RDA9FuYTFMM8OHo9HbQx1c6/u6hB+bS/4yQgIkFvxTGpe/YrbTeZK2E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
> In other words, something like this seems like the right thing to do:
>
> diff --git a/mm/gup.c b/mm/gup.c
> index 7d43ce717b24..4dab311c9607 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }
> @@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }

Thanks John, if you want to go this way:

Reviewed-by: Chris Mason <mason@kernel.org>

-chris

